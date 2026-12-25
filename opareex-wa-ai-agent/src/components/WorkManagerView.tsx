import { useMemo, useState, type FormEvent } from 'react';
import {
  ArrowRight,
  CheckCircle2,
  Circle,
  Columns3,
  List,
  Plus,
  Search,
  Trash2,
  User,
} from 'lucide-react';
import type {
  DueItem,
  StaffMember,
  TaskCategory,
  TaskPriority,
  TaskStatus,
  ViewTab,
  WorkTask,
} from '../types';
import { formatBDT } from '../data/seed';
import { useLanguage } from '../data/i18n';

interface WorkManagerViewProps {
  tasks: WorkTask[];
  staff: StaffMember[];
  pastDues: DueItem[];
  attentionCount: number;
  queuedCount: number;
  onAddTask: (task: Omit<WorkTask, 'id' | 'createdAt' | 'status'>) => void;
  onSetStatus: (id: string, status: TaskStatus) => void;
  onDeleteTask: (id: string) => void;
  onNavigate: (tab: ViewTab) => void;
}

const PRIORITIES: TaskPriority[] = ['High', 'Normal', 'Low'];
const CATEGORIES: TaskCategory[] = ['Booking', 'Follow-up', 'Payment', 'Order', 'Team'];
const STATUSES: TaskStatus[] = ['To Do', 'In Progress', 'Done'];

export function WorkManagerView({
  tasks,
  staff,
  pastDues,
  attentionCount,
  queuedCount,
  onAddTask,
  onSetStatus,
  onDeleteTask,
  onNavigate,
}: WorkManagerViewProps) {
  const { t } = useLanguage();
  const [layout, setLayout] = useState<'board' | 'list'>('board');
  const [search, setSearch] = useState('');
  const [categoryFilter, setCategoryFilter] = useState<'All' | TaskCategory>('All');

  const [title, setTitle] = useState('');
  const [priority, setPriority] = useState<TaskPriority>('Normal');
  const [category, setCategory] = useState<TaskCategory>('Follow-up');
  const [assignee, setAssignee] = useState(staff[0]?.name ?? 'Owner');
  const [dueLabel, setDueLabel] = useState('Today');

  const filtered = useMemo(() => {
    const q = search.trim().toLowerCase();
    return tasks
      .filter((t) => categoryFilter === 'All' || t.category === categoryFilter)
      .filter(
        (t) =>
          !q ||
          t.title.toLowerCase().includes(q) ||
          t.assignee.toLowerCase().includes(q) ||
          t.category.toLowerCase().includes(q)
      );
  }, [tasks, search, categoryFilter]);

  const todoCount = tasks.filter((t) => t.status === 'To Do').length;
  const progCount = tasks.filter((t) => t.status === 'In Progress').length;
  const doneCount = tasks.filter((t) => t.status === 'Done').length;
  const overdueTotal = pastDues.reduce((s, d) => s + d.amount, 0);

  const handleSubmit = (e: FormEvent) => {
    e.preventDefault();
    if (!title.trim()) return;
    onAddTask({
      title: title.trim(),
      priority,
      category,
      assignee,
      dueLabel,
    });
    setTitle('');
  };

  const nextStatus = (status: TaskStatus): TaskStatus =>
    status === 'To Do' ? 'In Progress' : status === 'In Progress' ? 'Done' : 'To Do';

  return (
    <div className="mx-auto max-w-7xl px-4 py-6 sm:px-6">
      {/* Header */}
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div>
          <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">
            {t.tasksSub}
          </p>
          <h1 className="mt-1 text-2xl font-extrabold text-[#F7F7F1] sm:text-3xl">
            {t.tasksHeading}
          </h1>
        </div>

        <div className="flex items-center gap-1 rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] p-1">
          <button
            onClick={() => setLayout('board')}
            className={`inline-flex items-center gap-1.5 rounded-lg px-3 py-1.5 text-xs font-bold ${
              layout === 'board' ? 'nav-tab-active' : 'text-[#C9D0D6]'
            }`}
          >
            <Columns3 className="h-3.5 w-3.5" /> {t.boardView}
          </button>
          <button
            onClick={() => setLayout('list')}
            className={`inline-flex items-center gap-1.5 rounded-lg px-3 py-1.5 text-xs font-bold ${
              layout === 'list' ? 'nav-tab-active' : 'text-[#C9D0D6]'
            }`}
          >
            <List className="h-3.5 w-3.5" /> {t.listView}
          </button>
        </div>
      </div>

      {/* Live Action Shortcuts */}
      <div className="mt-5 grid grid-cols-2 gap-3 lg:grid-cols-4">
        <button
          onClick={() => onNavigate('inbox')}
          className="glass-card glass-card-hover rounded-2xl p-4 text-left"
        >
          <p className="text-[11px] font-semibold text-[#6F7780]">Human Handoffs</p>
          <p className="mt-1 text-2xl font-extrabold text-[#F7F7F1]">{attentionCount}</p>
          <p className="mt-1 text-[11px] font-bold text-[#C7FF2E]">Open Inbox →</p>
        </button>
        <button
          onClick={() => onNavigate('booking')}
          className="glass-card glass-card-hover rounded-2xl p-4 text-left"
        >
          <p className="text-[11px] font-semibold text-[#6F7780]">Queued Reminders</p>
          <p className="mt-1 text-2xl font-extrabold text-[#F7F7F1]">{queuedCount}</p>
          <p className="mt-1 text-[11px] font-bold text-[#C7FF2E]">Send Queue →</p>
        </button>
        <button
          onClick={() => onNavigate('booking')}
          className="glass-card glass-card-hover rounded-2xl p-4 text-left"
        >
          <p className="text-[11px] font-semibold text-[#6F7780]">Overdue Dues</p>
          <p className="mt-1 text-2xl font-extrabold text-[#F7F7F1]">{formatBDT(overdueTotal)}</p>
          <p className="mt-1 text-[11px] font-bold text-[#C7FF2E]">Collect via bKash →</p>
        </button>
        <div className="glass-card rounded-2xl p-4">
          <p className="text-[11px] font-semibold text-[#6F7780]">Task Progress</p>
          <p className="mt-1 text-2xl font-extrabold text-[#F7F7F1]">
            {doneCount}/{tasks.length}
          </p>
          <p className="mt-1 text-[11px] text-[#C9D0D6]">
            {todoCount} To Do • {progCount} Active
          </p>
        </div>
      </div>

      {/* Quick Add Task Bar */}
      <form
        onSubmit={handleSubmit}
        className="glass-card mt-5 grid gap-2.5 rounded-2xl p-4 sm:grid-cols-2 lg:grid-cols-12"
      >
        <input
          type="text"
          value={title}
          onChange={(e) => setTitle(e.target.value)}
          placeholder={t.taskPlaceholder}
          className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] px-3.5 py-2.5 text-sm text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E] sm:col-span-2 lg:col-span-4"
        />
        <select
          value={category}
          onChange={(e) => setCategory(e.target.value as TaskCategory)}
          className="rounded-xl border border-[#C9D0D6]/20 bg-[#0A0A0A] px-3 py-2.5 text-xs font-semibold text-[#F7F7F1] outline-none lg:col-span-2"
        >
          {CATEGORIES.map((c) => (
            <option key={c}>{c}</option>
          ))}
        </select>
        <select
          value={priority}
          onChange={(e) => setPriority(e.target.value as TaskPriority)}
          className="rounded-xl border border-[#C9D0D6]/20 bg-[#0A0A0A] px-3 py-2.5 text-xs font-semibold text-[#F7F7F1] outline-none lg:col-span-1"
        >
          {PRIORITIES.map((p) => (
            <option key={p}>{p}</option>
          ))}
        </select>
        <select
          value={assignee}
          onChange={(e) => setAssignee(e.target.value)}
          className="rounded-xl border border-[#C9D0D6]/20 bg-[#0A0A0A] px-3 py-2.5 text-xs font-semibold text-[#F7F7F1] outline-none lg:col-span-2"
        >
          <option value="Owner">Owner</option>
          {staff.map((st) => (
            <option key={st.id} value={st.name}>
              {st.name}
            </option>
          ))}
        </select>
        <select
          value={dueLabel}
          onChange={(e) => setDueLabel(e.target.value)}
          className="rounded-xl border border-[#C9D0D6]/20 bg-[#0A0A0A] px-3 py-2.5 text-xs font-semibold text-[#F7F7F1] outline-none lg:col-span-1"
        >
          <option>Today</option>
          <option>Tomorrow</option>
          <option>This Week</option>
        </select>
        <button
          type="submit"
          className="btn-liquid inline-flex items-center justify-center gap-1.5 rounded-xl px-4 py-2.5 text-xs font-extrabold sm:col-span-2 lg:col-span-2"
        >
          <Plus className="h-4 w-4" /> {t.addTask}
        </button>
      </form>

      {/* Filters */}
      <div className="mt-4 flex flex-wrap items-center justify-between gap-3">
        <div className="no-scrollbar flex items-center gap-1.5 overflow-x-auto">
          {(['All', ...CATEGORIES] as const).map((c) => (
            <button
              key={c}
              onClick={() => setCategoryFilter(c)}
              className={`shrink-0 rounded-full border px-3 py-1 text-xs font-semibold ${
                categoryFilter === c
                  ? 'nav-tab-active border-transparent font-extrabold'
                  : 'border-[#C9D0D6]/20 text-[#C9D0D6]'
              }`}
            >
              {c}
            </button>
          ))}
        </div>
        <div className="relative w-full sm:w-56">
          <Search className="pointer-events-none absolute left-3 top-1/2 h-3.5 w-3.5 -translate-y-1/2 text-[#6F7780]" />
          <input
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            placeholder="Search work..."
            className="w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] py-2 pl-8 pr-3 text-xs text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E]"
          />
        </div>
      </div>

      {/* BOARD OR LIST */}
      {layout === 'board' ? (
        <div className="mt-5 grid gap-4 lg:grid-cols-3">
          {STATUSES.map((col) => {
            const colTasks = filtered.filter((t) => t.status === col);
            return (
              <div key={col} className="glass-card rounded-2xl p-4">
                <div className="mb-3 flex items-center justify-between">
                  <h2 className="text-sm font-extrabold text-[#F7F7F1]">{col}</h2>
                  <span className="rounded-full bg-[#C7FF2E]/15 px-2 py-0.5 text-[11px] font-bold text-[#C7FF2E]">
                    {colTasks.length}
                  </span>
                </div>
                <div className="space-y-2.5">
                  {colTasks.length === 0 ? (
                    <p className="rounded-xl border border-dashed border-[#C9D0D6]/20 py-6 text-center text-xs text-[#6F7780]">
                      No tasks in {col}
                    </p>
                  ) : (
                    colTasks.map((task) => (
                      <div
                        key={task.id}
                        className="rounded-xl border border-[#C9D0D6]/18 bg-[#F7F7F1]/[0.04] p-3.5 transition hover:border-[#C7FF2E]/50"
                      >
                        <div className="flex items-start justify-between gap-2">
                          <span
                            className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${
                              task.priority === 'High'
                                ? 'bg-[#C7FF2E] text-[#0A0A0A]'
                                : task.priority === 'Normal'
                                  ? 'bg-[#C9D0D6]/20 text-[#F7F7F1]'
                                  : 'bg-[#6F7780]/25 text-[#C9D0D6]'
                            }`}
                          >
                            {task.priority}
                          </span>
                          <span className="text-[10px] font-semibold text-[#6F7780]">
                            {task.dueLabel}
                          </span>
                        </div>
                        <p
                          className={`mt-2 text-sm font-bold ${
                            task.status === 'Done'
                              ? 'text-[#6F7780] line-through'
                              : 'text-[#F7F7F1]'
                          }`}
                        >
                          {task.title}
                        </p>
                        <div className="mt-2 flex flex-wrap items-center justify-between gap-2 text-[11px] text-[#C9D0D6]">
                          <span className="inline-flex items-center gap-1">
                            <User className="h-3 w-3 text-[#C7FF2E]" /> {task.assignee}
                          </span>
                          <span className="rounded-md bg-[#F7F7F1]/[0.06] px-1.5 py-0.5 text-[10px]">
                            {task.category}
                          </span>
                        </div>
                        <div className="mt-3 flex items-center justify-between border-t border-[#C9D0D6]/12 pt-2.5">
                          <button
                            onClick={() => onSetStatus(task.id, nextStatus(task.status))}
                            className="inline-flex items-center gap-1 text-[11px] font-bold text-[#C7FF2E] hover:underline"
                          >
                            {task.status === 'Done' ? 'Reopen' : `Move to ${nextStatus(task.status)}`}
                            <ArrowRight className="h-3 w-3" />
                          </button>
                          <button
                            onClick={() => onDeleteTask(task.id)}
                            aria-label="Delete task"
                            className="text-[#6F7780] hover:text-rose-400"
                          >
                            <Trash2 className="h-3.5 w-3.5" />
                          </button>
                        </div>
                      </div>
                    ))
                  )}
                </div>
              </div>
            );
          })}
        </div>
      ) : (
        <div className="glass-card mt-5 divide-y divide-[#C9D0D6]/12 rounded-2xl">
          {filtered.map((task) => {
            const done = task.status === 'Done';
            return (
              <div
                key={task.id}
                className="flex flex-wrap items-center justify-between gap-3 px-4 py-3.5"
              >
                <div className="flex min-w-0 items-center gap-3">
                  <button
                    onClick={() => onSetStatus(task.id, done ? 'To Do' : 'Done')}
                    className="shrink-0 text-[#C7FF2E]"
                  >
                    {done ? <CheckCircle2 className="h-5 w-5" /> : <Circle className="h-5 w-5" />}
                  </button>
                  <div className="min-w-0">
                    <p
                      className={`truncate text-sm font-bold ${
                        done ? 'text-[#6F7780] line-through' : 'text-[#F7F7F1]'
                      }`}
                    >
                      {task.title}
                    </p>
                    <p className="text-[11px] text-[#6F7780]">
                      {task.category} • {task.assignee} • {task.dueLabel}
                    </p>
                  </div>
                </div>
                <div className="flex items-center gap-2">
                  <select
                    value={task.status}
                    onChange={(e) => onSetStatus(task.id, e.target.value as TaskStatus)}
                    className="rounded-lg border border-[#C9D0D6]/20 bg-[#0A0A0A] px-2.5 py-1 text-xs font-semibold text-[#F7F7F1]"
                  >
                    {STATUSES.map((s) => (
                      <option key={s}>{s}</option>
                    ))}
                  </select>
                  <button
                    onClick={() => onDeleteTask(task.id)}
                    className="rounded-lg p-1.5 text-[#6F7780] hover:text-rose-400"
                  >
                    <Trash2 className="h-4 w-4" />
                  </button>
                </div>
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}
