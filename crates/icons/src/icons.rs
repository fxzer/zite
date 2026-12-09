use std::sync::Arc;

use serde::{Deserialize, Serialize};
use strum::{EnumIter, EnumString, IntoStaticStr};

#[derive(
    Debug, PartialEq, Eq, Copy, Clone, EnumIter, EnumString, IntoStaticStr, Serialize, Deserialize,
)]
#[strum(serialize_all = "snake_case")]
pub enum IconName {
    AgentClaude,
    AgentCodex,
    AgentOpencode,
    AgentFast,
    AgentFastFilled,
    AgentArrowDown,
    AgentArrowRight,
    AgentArrowUp,
    AgentArrowUpRight,
    AgentBookmark,
    AgentBookmarkFilled,
    AgentBot,
    AgentChatRoundLine,
    AgentCheck,
    AgentChecklist,
    AgentClose,
    AgentCommand,
    AgentCopy,
    AgentDangerTriangle,
    AgentDocument,
    AgentDocumentAdd,
    AgentFolder,
    AgentFolderWithFiles,
    AgentGitBranch,
    AgentGlobal,
    AgentMagnifer,
    AgentMicrophone,
    AgentPaperclip,
    AgentPen,
    AgentPin,
    AgentRestart,
    AgentSend,
    AgentStar,
    AgentStarFilled,
    AgentTerminal,
    AgentWidget,
    AgentWrapText,
    Archive,
    ArrowCircle,
    ArrowDown,
    ArrowDown10,
    ArrowLeft,
    ArrowRight,
    ArrowUp,
    ArrowUpRight,
<<<<<<< 99c90e63bd0248a1eb8a32065c8010a620ea6e5f
    Attach,
=======
    AtSign,
>>>>>>> cafee3bae0b0684bb30145f66ea45f7fa964393c
    AudioOff,
    Backspace,
    Bell,
    Binary,
    Bitbucket,
    Blocks,
    Bookmark,
    BoltFilled,
    BoltOutlined,
    Book,
    Box,
    BoxOpen,
    CaseSensitive,
    Chat,
    Check,
    ChevronDown,
    ChevronDownUp,
    ChevronLeft,
    ChevronRight,
    ChevronUp,
    ChevronUpDown,
    Circle,
    CircleHelp,
    Clock,
    Close,
    CloudDownload,
    Code,
    Codeberg,
    Command,
    Compact,
    Control,
    Copy,
    Crosshair,
    CursorIBeam,
    Dash,
<<<<<<< 99c90e63bd0248a1eb8a32065c8010a620ea6e5f
    ActivityAgent,
    ActivityDebug,
    ActivityExplorer,
    ActivityOutline,
    ActivitySearch,
    ActivitySettings,
    ActivitySourceControl,
=======
>>>>>>> cafee3bae0b0684bb30145f66ea45f7fa964393c
    Debug,
    DebugBreakpoint,
    DebugContinue,
    DebugContinueThread,
    DebugDetach,
    DebugDisabledBreakpoint,
    DebugDisabledLogBreakpoint,
    DebugLogBreakpoint,
    DebugPause,
    DebugStepInto,
    DebugStepOut,
    DebugStepOver,
    Delete,
    Diff,
    DiffSplit,
    DiffSplitAuto,
    DiffUnified,
    Disconnected,
    Download,
    EditorAtom,
    EditorCursor,
    EditorEmacs,
    EditorJetBrains,
    EditorSublime,
    EditorVsCode,
    Ellipsis,
    Envelope,
    Eraser,
    Escape,
    Exit,
    ExpandDown,
    ExpandUp,
    ExpandVertical,
    Eye,
    EyeOff,
<<<<<<< 99c90e63bd0248a1eb8a32065c8010a620ea6e5f
=======
    FastForward,
    FastForwardOff,
    FastForwardUltrafast,
>>>>>>> cafee3bae0b0684bb30145f66ea45f7fa964393c
    File,
    FileCode,
    FileCodeOff,
    FileDiff,
    FileDoc,
    FileGit,
    FileIgnored,
    FileLock,
    FileMultiple,
    FileTree,
    Filter,
    FilterFunnel,
    Flame,
    FoldVertical,
    Folder,
    FolderInclude,
    FolderOpen,
    FolderSearch,
    Font,
    FontSize,
    FontWeight,
    Forgejo,
    GenericClose,
    GenericMaximize,
    GenericMinimize,
    GenericRestore,
    Gerrit,
    GitBranch,
    GitBranchPlus,
    GitCommit,
    GitGraph,
    GitWorktree,
    Gitea,
    Github,
    Gitlab,
    Hash,
    HistoryRerun,
    Image,
<<<<<<< 99c90e63bd0248a1eb8a32065c8010a620ea6e5f
    Indicator,
=======
    Inception,
>>>>>>> cafee3bae0b0684bb30145f66ea45f7fa964393c
    Info,
    Json,
    Keyboard,
    LineHeight,
    Link,
    Linux,
    ListCollapse,
    ListExpand,
    ListTree,
    LoadCircle,
    LocationEdit,
    Lock,
    MagnifyingGlass,
    Maximize,
    MaximizeAlt,
    Menu,
    MicMute,
    Minimize,
    Notepad,
    Option,
    PageDown,
    PageUp,
    Pencil,
    Person,
    Pin,
    PlayFilled,
    PlayOutlined,
    Plus,
    Power,
    Public,
    PullRequest,
    Quote,
    Regex,
    Replace,
    ReplaceAll,
    ReplaceNext,
    ReplyArrowRight,
    Rerun,
    Return,
    RotateCcw,
    RotateCw,
    Screen,
    SelectAll,
    Send,
    Server,
    Settings,
    Shift,
    Slash,
    Sourcehut,
    Space,
    Sparkle,
    Split,
    SplitAlt,
    SquareDot,
    SquareMinus,
    SquarePlus,
    SquareR,
    Star,
    Stop,
    Tab,
    Table,
    Terminal,
    TerminalAlt,
    TextWrap,
    TextUnwrap,
    ThisWindow,
<<<<<<< 99c90e63bd0248a1eb8a32065c8010a620ea6e5f
=======
    Thread,
    ThreadFromSummary,
    ThreadsSidebarLeftClosed,
    ThreadsSidebarLeftOpen,
    ThreadsSidebarRightClosed,
    ThreadsSidebarRightOpen,
    ThumbsDown,
    ThumbsUp,
    TodoComplete,
    TodoPending,
    TodoProgress,
    ToolDeleteFile,
    ToolDiagnostics,
    ToolHammer,
    ToolPencil,
    ToolSearch,
    ToolTerminal,
    ToolThink,
>>>>>>> cafee3bae0b0684bb30145f66ea45f7fa964393c
    ToolWeb,
    Trash,
    Triangle,
    Undo,
    Unpin,
    UserCheck,
    Warning,
    Zite,
    WholeWord,
    XCircle,
}

impl IconName {
    /// Returns the path to this icon.
    pub fn path(&self) -> Arc<str> {
        let file_stem: &'static str = self.into();
        format!("icons/{file_stem}.svg").into()
    }
}

#[cfg(test)]
mod tests {
    use std::path::PathBuf;

    use strum::{IntoEnumIterator as _, ParseError};

    use crate::IconName;

    #[test]
    fn test_all_icons_exist() {
        let asset_path = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../assets");

        for icon in IconName::iter() {
            let icon_path = asset_path.join(&*icon.path());
            assert!(
                icon_path.exists(),
                "Icon {icon:?} does not exist at {icon_path:?}",
            );
        }
    }

    #[test]
    fn test_no_dangling_icons() -> Result<(), ParseError> {
        let icons_dir = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../assets/icons");

        for entry in std::fs::read_dir(&icons_dir).expect("failed to read icons directory") {
            let path = entry.expect("failed to read icons directory entry").path();
            if path.extension().is_none_or(|extension| extension != "svg") {
                continue;
            }
            let file_stem = path
                .file_stem()
                .and_then(|file_stem| file_stem.to_str())
                .expect("icon file name is not valid UTF-8");

            file_stem.parse::<IconName>()?;
        }

        Ok(())
    }
}
