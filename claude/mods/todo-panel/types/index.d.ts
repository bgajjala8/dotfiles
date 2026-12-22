export type TodoText = string

declare module 'claude-code' {
  interface PluginState {
    'todo-panel': { text: Shaped<TodoText> }
  }
}
