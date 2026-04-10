
export function strFromRes(res: Resource, context: Context | undefined): string {
  if (context === undefined) {
    return '';
  }
  try {
    return context.resourceManager.getStringSync(res.id);
  } catch (error) {
    return '';
  }
}
