# Windows 11 Context Menu Manager

A simple interactive Windows batch utility to switch between the Windows 11 default context menu and the classic Windows 10-style right-click menu.

## Download

[**Download Win11_Context_Menu_Manager.bat**](./Win11_Context_Menu_Manager.bat)

On GitHub, open the BAT file and select **Raw** or **Download raw file** to save it.

## Menu options

1. **Enable Windows 10 classic right-click menu** — creates the classic-menu registry override for the current Windows account.
2. **Restore Windows 11 default right-click menu** — removes that override.
3. **Check current setting** — reports whether the override is present.
4. **Exit**

The utility asks for Y/N confirmation before registry changes and separately asks whether to restart Windows Explorer.

## How to use

1. Download `Win11_Context_Menu_Manager.bat`.
2. Double-click the downloaded BAT file. Administrator rights are not normally required; it modifies only the current user's `HKEY_CURRENT_USER` registry hive.
3. Choose option **1** to enable the classic menu or option **2** to restore the Windows 11 menu.
4. Confirm with **Y**.
5. Choose **Y** to restart Explorer immediately, or **N** to restart it later/sign out and back in.

## Registry details

The classic-menu option creates:

```
HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32
```

The restore option deletes the `{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}` override under the current user's `CLSID` key.

## Notes

- Changes apply only to the Windows account running the script.
- The script does not delete personal files or data.
- Review the BAT file before running it. It makes a registry change on your computer.
- Windows updates may change context-menu behavior or compatibility.
