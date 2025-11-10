# DXB Boat Party

An iOS application for displaying boat party event information in Dubai, built using Swift and UIKit with the MVP (Model-View-Presenter) architecture pattern.

## Architecture

### Design Pattern: MVP (Model-View-Presenter)

The application follows the **MVP architecture pattern** to separate concerns and improve testability:

```
┌─────────────┐         ┌──────────────┐         ┌─────────────┐
│    View     │◄───────►│  Presenter   │◄───────►│    Model    │
│ (UI Layer)  │         │ (Business    │         │   (Data)    │
│             │         │   Logic)     │         │             │
└─────────────┘         └──────────────┘         └─────────────┘
```

#### Layer Responsibilities

**View (`DXBBoatPartyViewController`)**
- Displays UI elements (labels, images, buttons)
- Handles user interactions
- Delegates business logic to the Presenter
- Implements `BaseView` protocol for Presenter callbacks

**Presenter (`DXBBoatPartyPresenter`)**
- Coordinates between View and Model
- Fetches data from services
- Handles asynchronous operations using `async/await`
- Updates the View on the main thread
- Implements `BasePresenter` protocol

**Model**
- **Entities**: `Event` struct (conforms to `ParseObject`)
- **Services**: 
  - `BackForAppService`: Manages Parse SDK and data fetching
  - `FetchCoverImageService`: Handles image downloading
  - `BackForAppConstants`: Stores API configuration

### Project Structure

```
DXBBoatParty/
├── App/
│   ├── AppDelegate.swift          # App lifecycle management
│   └── SceneDelegate.swift        # Scene configuration & dependency injection
├── Model/
│   ├── Event.swift                # Event data model (ParseObject)
│   └── Services/
│       ├── BackForAppService.swift       # Parse SDK & event fetching
│       ├── FetchCoverImageService.swift  # Image downloading
│       └── BackForAppConstants.swift     # API credentials
├── View/
│   └── DXBBoatPartyViewController.swift  # Main UI implementation
├── Presenter/
│   └── DXBBoatPartyPresenter.swift       # Business logic layer
├── Resources/
│   ├── Assets.xcassets
│   └── LaunchScreen.storyboard
└── Info.plist
```

## Dependency Management

### Swift Package Manager (SPM)

The project uses **Swift Package Manager** for dependency management, which is integrated directly into Xcode.

#### Current Dependencies

- **ParseSwift** - Backend-as-a-Service (BaaS) SDK for Back4App integration
  - Package URL: `https://github.com/parse-community/Parse-Swift`
  - Used for: Data persistence, queries, and backend communication

#### Adding Dependencies

To add new packages:
1. Open `DXBBoatParty.xcodeproj` in Xcode
2. Go to **File → Add Package Dependencies**
3. Enter the package repository URL
4. Select version requirements
5. Add to the DXBBoatParty target

#### Why SPM?

- **Native Integration**: Built into Xcode, no external tools needed
- **Version Control Friendly**: Clean git history without `Pods/` directory
- **Modern**: Apple's recommended approach for Swift projects
- **Lightweight**: No Ruby dependencies or complex setup

## Backend Integration

### Back4App (Parse Server)

The app connects to Back4App, a Parse-based Backend-as-a-Service:

- **Application ID**: Configured in `BackForAppConstants`
- **Client Key**: Secured in constants file
- **Server URL**: `https://parseapi.back4app.com`

The `Event` model syncs with the Parse backend to fetch event details including:
- Title, date, location
- Artist information
- Event description
- Cover image

