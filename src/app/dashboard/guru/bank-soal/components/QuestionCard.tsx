import { Question } from '../utils/type';
import DifficultyBadge from './DifficultyBadge';

export default function QuestionCard({ question, index }: { question: Question; index: number }) {
  return (
    <div className="bg-white rounded-xl border border-slate-200 shadow-sm p-5">
      <div className="flex items-start justify-between gap-4 mb-3">
        <p className="font-semibold text-slate-800">
          <span className="text-slate-400 mr-2">{index + 1}.</span>{question.question}
        </p>
        <div className="flex gap-2 shrink-0">
          <DifficultyBadge difficulty={question.difficulty} />
        </div>
      </div>

      {/* Pilihan */}
      <div className="grid grid-cols-1 sm:grid-cols-2 gap-2 mb-3">
        {(Array.isArray(question.options) ? question.options : []).map((p, pi) => {
          const isAnswer = p === question.answer_key;
          return (
            <div
              key={pi}
              className={`text-sm px-3 py-2 rounded-lg border ${
                isAnswer
                  ? 'bg-green-50 border-green-300 text-green-800 font-semibold'
                  : 'bg-slate-50 border-slate-200 text-slate-600'
              }`}
            >
              {isAnswer && <span className="mr-1">✓</span>}{p}
            </div>
          );
        })}
      </div>

      {/* Penjelasan */}
      {question.explanation && (
        <p className="text-sm text-slate-500 bg-blue-50 border border-blue-100 rounded-lg px-3 py-2">
          💡 {question.explanation}
        </p>
      )}
    </div>
  );
}
