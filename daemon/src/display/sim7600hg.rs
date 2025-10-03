use tokio::sync::mpsc::Receiver;
use tokio_util::{sync::CancellationToken, task::TaskTracker};

use crate::{
    config,
    display::{DisplayState, headless},
};

pub fn update_ui(
    task_tracker: &TaskTracker,
    config: &config::Config,
    shutdown_token: CancellationToken,
    ui_update_rx: Receiver<DisplayState>,
) {
    headless::update_ui(task_tracker, config, shutdown_token, ui_update_rx);
}
