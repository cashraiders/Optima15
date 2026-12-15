import SwiftUI

struct MotiveVehicleWorkshop: View {
    @EnvironmentObject private var store: MotiveDealership
    let car: MotiveCar
    let owned: Bool
    let repair: (MotiveFault) -> Void
    @State private var expanded: MotiveSystem?
    @State private var message = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            inspectionHeading()
            inspectionProgress()
            if !message.isEmpty { MotiveDeskStyle.feedback(message) }
            ForEach(MotiveSystem.allCases, id: \.self) { system in
                systemCard(system)
            }
        }
        .onChange(of: owned, initial: true) { _, isOwned in
            if isOwned, expanded == nil { expanded = car.visibleFaults.first?.system }
        }
    }

    private func inspectionHeading() -> some View {
        VStack(alignment: .leading, spacing: 7) {
            MotiveDeskStyle.section(owned ? "Workshop order" : "Inspection report")
            MotiveDeskStyle.bodyCopy(owned ? "Inspect each system and authorize individual repairs. Completed work is included in the vehicle’s cost basis." : "Check each system before making an offer. Findings reveal the work this vehicle may need.")
        }
    }

    private func inspectionProgress() -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                MotiveDeskStyle.label("Systems checked")
                Spacer()
                MotiveDeskStyle.label("\(car.inspected.count) / \(MotiveSystem.allCases.count)", color: MotiveInk.dark)
            }
            HStack(spacing: 3) {
                ForEach(MotiveSystem.allCases, id: \.self) { system in
                    Rectangle()
                        .fill(car.inspected.contains(system) ? MotiveInk.orange : MotiveInk.line)
                        .frame(height: 4)
                }
            }
        }
        .accessibilityElement(children: .combine)
    }

    private func systemCard(_ system: MotiveSystem) -> some View {
        let checked = car.inspected.contains(system)
        let findings = car.visibleFaults.filter { $0.system == system }
        let isOpen = expanded == system
        return VStack(alignment: .leading, spacing: 0) {
            Button { tapSystem(system, checked: checked) } label: {
                HStack(spacing: 12) {
                    Image(systemName: system.symbol)
                        .font(.system(size: 17, weight: .medium))
                        .frame(width: 34, height: 36)
                        .foregroundStyle(checked ? MotiveInk.orange : MotiveInk.dark)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(system.title).font(MotiveType.body(16, .semibold))
                        MotiveDeskStyle.label(systemStatus(checked, count: findings.count), size: 9)
                    }
                    Spacer(minLength: 3)
                    if checked {
                        Image(systemName: isOpen ? "chevron.up" : "chevron.down")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(MotiveInk.muted)
                    } else {
                        HStack(spacing: 5) {
                            Text("Inspect").font(MotiveType.body(13, .semibold))
                            Image(systemName: "plus").font(.system(size: 11, weight: .semibold))
                        }
                        .foregroundStyle(MotiveInk.orange)
                    }
                }
                .frame(minHeight: 55)
                .padding(.horizontal, 10)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(checked ? system.title + " report" : "Inspect " + system.title)
            .accessibilityValue(checked ? (isOpen ? "Expanded" : "Collapsed") : "Unchecked")
            if isOpen && checked {
                MotiveDeskStyle.rule()
                findingsReport(system, findings: findings)
                    .padding(13)
            }
        }
        .overlay { Rectangle().strokeBorder(MotiveInk.line, lineWidth: 1) }
    }

    private func tapSystem(_ system: MotiveSystem, checked: Bool) {
        if checked {
            withAnimation { expanded = expanded == system ? nil : system }
        } else {
            message = store.inspect(car.id, system: system)
            withAnimation { expanded = system }
        }
    }

    private func systemStatus(_ checked: Bool, count: Int) -> String {
        guard checked else { return "Awaiting inspection" }
        if count == 0 { return "Clear" }
        return count == 1 ? "1 finding" : "\(count) findings"
    }

    private func findingsReport(_ system: MotiveSystem, findings: [MotiveFault]) -> some View {
        let completed = car.faults.filter { $0.system == system && car.repairedIDs.contains($0.id) }
        return VStack(alignment: .leading, spacing: 14) {
            if findings.isEmpty {
                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    Image(systemName: "checkmark.circle").font(.system(size: 13))
                    MotiveDeskStyle.bodyCopy("No outstanding faults found in this system.", size: 13)
                }
            }
            ForEach(findings, id: \.id) { fault in
                findingRow(fault)
            }
            ForEach(completed, id: \.id) { fault in
                Label(fault.repairName + " completed", systemImage: "checkmark.circle.fill")
                    .font(MotiveType.body(13, .medium))
                    .foregroundStyle(MotiveInk.muted)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func findingRow(_ fault: MotiveFault) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(fault.title).font(MotiveType.body(15, .bold))
            MotiveDeskStyle.bodyCopy(fault.symptom, size: 13)
            MotiveDeskStyle.tableRow("Repair estimate", MotiveDeskStyle.amount(fault.cost))
            if owned {
                if car.listPrice == nil {
                    MotiveDeskStyle.action("Review repair", symbol: "wrench.and.screwdriver", style: .secondary) { repair(fault) }
                } else {
                    MotiveDeskStyle.bodyCopy("Withdraw the sale listing to authorize this repair.", size: 12)
                }
            }
        }
    }
}
