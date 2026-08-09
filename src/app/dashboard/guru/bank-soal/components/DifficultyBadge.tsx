import { Question } from '../utils/type';

const LEVEL_LABEL: Record<number, string> = { 1: 'Mudah', 2: 'Sedang', 3: 'Sukar' };
const LEVEL_COLOR: Record<number, string> = {
  1: 'bg-green-100 text-green-700',
  2: 'bg-yellow-100 text-yellow-700',
  3: 'bg-red-100 text-red-700',
};

export default function DifficultyBadge({ difficulty }: { difficulty: number }) {
  return (
    <span className={`text-xs px-2 py-0.5 rounded-full font-semibold ${LEVEL_COLOR[difficulty] || LEVEL_COLOR[1]}`}>
      {LEVEL_LABEL[difficulty] || LEVEL_LABEL[1]}
    </span>
  );
}
