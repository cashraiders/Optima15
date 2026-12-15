# Lotline market desk

The iPhone subscribes to `/api/market` over WebSocket at launch and when it returns to the foreground. All connected dealers receive the same demand adjustments for budget cars, sports cars and collector cars. A new edition starts every 15 minutes. The app applies these percentages to its buyer market. Cash, stock, deals and player choices stay on the device.

## Publish on Netlify

1. Sign in to a Netlify team on a credit-based plan, including Free, or Enterprise with credits. Netlify Server currently runs in Early Access.
2. Drag the entire **Backend** folder into [Netlify Drop](https://app.netlify.com/drop). The included configuration selects Node 24, installs the locked dependency and builds the WebSocket server. A signed-in upload enables the build step.
3. Open the public production site. Its market desk page shows **Connected** and the three demand percentages when the WebSocket is working. If your team's projects start private, make this project public.
4. The iPhone build uses [car.cardealersimulatorgame.com](https://car.cardealersimulatorgame.com/) as its production host. If you move the service to another domain, open that site's dashboard, select **Download iPhone build configuration**, replace `CarDealer/Network/MotiveHost.plist` with that file and rebuild the iPhone app before distribution.

Players have no server setting or sign-in. Keep the production domain stable for existing installations.

[Netlify Drop](https://docs.netlify.com/start/quickstarts/netlify-drop-quickstart/) · [Netlify Server and plan availability](https://docs.netlify.com/build/server/) · [WebSocket support](https://docs.netlify.com/build/server/real-time/) · [Project names and default domains](https://docs.netlify.com/manage/projects/customize-project-name-and-cover-image/)

## Run locally

From the project root, with Node 24 or later installed:

```sh
cd Backend
npm ci
npm start
```

The server listens on the Mac's loopback interface at port 41783. A Debug iPhone Simulator build without `MotiveHost.plist` tries that address first. Builds with the bundled configuration, including Debug, use its secure WebSocket URL. Physical devices and Release builds fall back to the built-in production URL if the configuration is absent.

While the server is running, open [the local health endpoint](http://127.0.0.1:41783/api/health) to see its service name and protocol version.

The client uses the current cached edition or an on-device forecast when the host is unavailable. It retries in the foreground with bounded backoff, discards expired or malformed editions and closes its socket when the app leaves the foreground.
