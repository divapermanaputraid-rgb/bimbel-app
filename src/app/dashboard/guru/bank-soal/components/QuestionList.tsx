import { Question } from '../utils/type';
import QuestionCard from './QuestionCard';

export default function QuestionList({ questions, loading }: { questions: Question[]; loading: boolean }) {
  if (loading) {
    return <p className="text-slate-400 text-center py-12">Memuat soal...</p>;
  }

  if (questions.length === 0) {
    return (
      <div className="text-center py-12 bg-white rounded-xl border border-dashed border-slate-200">
        <p className="text-4xl mb-2">📭</p>
        <p className="text-slate-500">Belum ada soal untuk materi ini.</p>
      </div>
    );
  }

  return (
    <div className="space-y-4">
      {questions.map((q, i) => (
        <QuestionCard key={q.id} question={q} index={i} />
      ))}
    </div>
  );
}
