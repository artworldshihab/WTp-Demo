declare module '@barba/core' {
  interface BarbaTransitionData {
    current: { container: HTMLElement };
    next: { container: HTMLElement };
  }
  interface BarbaTransition {
    name?: string;
    leave?: (data: BarbaTransitionData) => void | Promise<unknown>;
    enter?: (data: BarbaTransitionData) => void | Promise<unknown>;
  }
  const barba: {
    init: (config?: { transitions?: BarbaTransition[] }) => void;
  };
  export default barba;
}
