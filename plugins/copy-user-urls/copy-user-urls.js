// @description Adds Copy User URL to user and message menus
// @version 1.0.1
// @author castdrian, Zergiv2

function userUrl(id) {
  return `https://discord.com/users/${id}`;
}

function copyUserUrl(id) {
  if (!id) {
    phoenix.ui.toast("No user");
    return;
  }
  phoenix.ui.copy(userUrl(id));
  phoenix.ui.toast("URL copied");
}

phoenix.ui.addMenuAction?.({
  target: "user",
  label: "Copy User URL",
  onPress(ctx) {
    copyUserUrl(ctx.userId ?? ctx.id);
  },
});

phoenix.ui.addMessageAction({
  label: "Copy author URL",
  visible: (ctx) => !!ctx.message?.author?.id,
  onPress(ctx) {
    copyUserUrl(ctx.message?.author?.id);
  },
});
