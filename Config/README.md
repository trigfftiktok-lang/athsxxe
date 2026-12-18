# ATH EXTERNAL private build configuration

The app reads `ATHHMACSecret` from `Info.plist`, and that value is expanded from
`ATH_HMAC_SECRET` at build time. Keep `ATH-Private.xcconfig` outside GitHub.

Build with Xcode or xcodebuild using:

```bash
xcodebuild -project ThreeOneOSSix.xcodeproj -scheme 3106 -configuration Release -xcconfig Config/ATH-Private.xcconfig
```

The public package token and Cloudflare URL remain in `Info.plist`; the HMAC
secret does not appear in source or the checked-in plist.
