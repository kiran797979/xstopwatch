# XStopwatch - React Stopwatch Application

A simple, functional stopwatch built with React that demonstrates state management and timer functionality.

## Features

- ⏱️ **Start/Stop Timer**: Toggle between start and stop states
- 🔄 **Reset Functionality**: Reset timer to 0:00 at any time
- 📊 **Time Formatting**: Display time in minutes:seconds format (m:ss)
- ⚡ **Real-time Updates**: Timer updates every second when running
- 🎯 **Boundary Handling**: Proper transition from 59 seconds to 1:00 minute

## Technical Implementation

- **Framework**: React 18.2.0
- **State Management**: React hooks (`useState`, `useEffect`)
- **Timer**: JavaScript `setInterval` and `clearInterval`
- **Component Type**: Functional component

## UI Specifications

### Initial State
- Heading: "Stopwatch"
- Display: "Time: 0:00"
- Buttons: "Start" and "Reset"

### Running State
- "Start" button changes to "Stop"
- Time increments every second
- "Reset" button remains available

### Stopped State
- "Stop" button changes back to "Start"
- Time display freezes at current value
- "Reset" button remains available

## Time Format Examples

- 5 seconds → `Time: 0:05`
- 59 seconds → `Time: 0:59`
- 60 seconds → `Time: 1:00`
- 65 seconds → `Time: 1:05`
- 125 seconds → `Time: 2:05`

## Getting Started

### Prerequisites
- Node.js (v14 or higher)
- npm or yarn

### Installation

1. Clone the repository:
```bash
git clone https://github.com/kiran797979/xstopwatch.git
cd xstopwatch
```

2. Install dependencies:
```bash
npm install
```

3. Start the development server:
```bash
npm start
```

4. Open [http://localhost:3000](http://localhost:3000) to view the app in your browser.

## Available Scripts

- `npm start` - Runs the app in development mode
- `npm build` - Builds the app for production
- `npm test` - Launches the test runner
- `npm eject` - Ejects from Create React App (one-way operation)

## Project Structure

```
src/
├── App.js          # Main stopwatch component
├── index.js        # React app entry point
└── ...
public/
├── index.html      # HTML template
└── ...
```

## Core Functionality

The stopwatch implementation includes:

1. **State Management**: Uses `useState` to track time (in seconds) and running status
2. **Timer Effect**: `useEffect` hook manages `setInterval` lifecycle
3. **Format Function**: Converts total seconds to "m:ss" format
4. **Event Handlers**: Start/stop toggle and reset functionality

## Browser Compatibility

This project works in all modern browsers that support:
- ES6 features
- React 18
- Modern JavaScript APIs

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License.
