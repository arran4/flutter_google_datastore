# flutter_google_datastore

![logo.png](assets/logo.png)

**Flutter Google Datastore** is a cross platform application for exploring and
editing Google Cloud Datastore.  It started life as a GUI for the Datastore
emulator but it can also connect to a live Cloud project using your `gcloud`
credentials.  The project provides installers for desktop, mobile and web so
you can browse your data from almost anywhere.

## Features

* Connect to the Datastore emulator or a real Cloud Datastore instance.
* Manage multiple projects and authentication profiles.
* Browse namespaces and kinds with paging support.
* View, edit and delete entity properties.
* Download entity properties as JSON or load properties from JSON files.

## Screenshots

The following screenshots use demo project and entity data.

### Project selection

![Configured emulator, demo and staging projects in the project selector](images/project-list-populated.png)

### Browsing entities

![Task entities in the selected Datastore kind](images/kind-entities-list.png)

### Editing a property

![Property editor with a string value and indexing checkbox](images/property-editor.png)

<details>
<summary>Earlier screenshots (2023)</summary>

![ksnip_20230926-200953.png](images/ksnip_20230926-200953.png)

![ksnip_20230926-201014.png](images/ksnip_20230926-201014.png)

![ksnip_20230926-201027.png](images/ksnip_20230926-201027.png)

![ksnip_20230926-201036.png](images/ksnip_20230926-201036.png)

![ksnip_20230926-210718.png](images/ksnip_20230926-210718.png)

![ksnip_20231114-142327.png](images%2Fksnip_20231114-142327.png)

![ksnip_20231114-142358.png](images%2Fksnip_20231114-142358.png)

![ksnip_20231114-142408.png](images%2Fksnip_20231114-142408.png)

![ksnip_20231114-142542.png](images%2Fksnip_20231114-142542.png)

![ksnip_20231114-142553.png](images%2Fksnip_20231114-142553.png)

![ksnip_20231114-152238.png](images%2Fksnip_20231114-152238.png)

![ksnip_20230926-220928.png](images/ksnip_20230926-220928.png)

</details>

## Downloads

Pre-built packages for Linux, macOS, Windows, Android and iOS are available on
the [GitHub releases](https://github.com/arran4/flutter_google_datastore/releases)
page.

### Flatpak (Linux)

Install [Flatpak](https://flatpak.org/setup/) for your distribution (signed OCI remotes require 1.17.1 or newer). Add the [signed Arran Flatpak repository](https://arran4.github.io/flatpak-repo/) and Flathub for shared runtimes:

```sh
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak remote-add --user --if-not-exists arran4-flatpak https://arran4.github.io/flatpak-repo/arran4-flatpak.flatpakrepo
flatpak install --user arran4-flatpak com.arran4.flutter.googledatastoreui.flutter_google_datastore//stable
flatpak run --user --branch=stable com.arran4.flutter.googledatastoreui.flutter_google_datastore
```

Update with `flatpak update --user`. The Flatpak is available for x86_64 Linux. It stores application data separately from native packages; configure credentials and emulator access inside the application. See the [repository instructions](https://github.com/arran4/flatpak-repo#readme) for troubleshooting.

### Scoop (Windows x64)

With [Scoop](https://scoop.sh/) and Git installed, add the [Arran bucket](https://github.com/arran4/scoop-bucket) once, then install:

```powershell
scoop bucket add arran4 https://github.com/arran4/scoop-bucket
scoop install arran4/flutter-google-datastore
```

Update using `scoop update flutter-google-datastore`.

### Chocolatey (Windows x64)

The [Chocolatey recipe collection](https://github.com/arran4/chocolatey-packages) is not an online package feed. Install [Chocolatey](https://docs.chocolatey.org/en-us/choco/setup/) and Git, then run the following in an elevated PowerShell terminal after reviewing the package recipe:

```powershell
git clone https://github.com/arran4/chocolatey-packages.git
cd chocolatey-packages/packages/flutter-google-datastore
choco pack
choco install flutter-google-datastore --source . --yes
```

To update, pull the latest recipe from the collection, run `choco pack` again and use `choco upgrade flutter-google-datastore --source . --yes`.

## Android installation identity

Android builds use the application ID `com.arran4.flutter.googledatastoreui`. Earlier releases (including
`v0.1.24`) used `com.example.flutter_google_datastore`. Android treats these as
separate applications: installing a new build will not upgrade an existing
installation or migrate its private data and settings. Keep the old installation
until you have recovered any local data you need.

## Building
This project uses [FastForge](https://github.com/fastforgedev/fastforge) (formerly
Flutter Distributor) to package releases. The workflow in
`.github/workflows/ci.yml` runs native Fastforge automatically. Install Fastforge 0.7.2 from its GitHub releases and run `fastforge workflow run --file .fastforge/workflows/linux.yml` (or `windows.yml` / `macos.yml`) on the matching host.

## Roadmap
* More authentication methods including android compatible Oauth2
* Ability to create an entity
* Export and import of multiple types both datastore / could and it's own

This project was born out of a personal need, and I welcome sponsorship to help enhance and maintain it for a wider audience.

## License

This project is licensed under the AGPL-3.0 License - see the [LICENSE](LICENSE) file for details.
