'use client';
import { useState } from 'react';

type Subject = { id: string; nama: string; kelas: number; icon: string };
type Material = { id: string; judul: string; urutan: number };
type Question = {
  id: string; material_id: string; tipe: string;
  soal: string; pilihan: string[]; jawaban_benar: string;
  level: number; xp: number; explanation: string | null; updated_at: string | null;
};

const LEVEL_LABEL: Record<number, string> = { 1: 'Mudah', 2: 'Sedang', 3: 'Sukar' };
const LEVEL_COLOR: Record<number, string> = {
  1: 'bg-green-100 text-green-700',
  2: 'bg-yellow-100 text-yellow-700',
  3: 'bg-red-100 text-red-700',
};

export default function BankSoalClient({ subjects }: { subjects: Subject[] }) {
  const [selectedSubject, setSelectedSubject] = useState<Subject | null>(null);
  const [materials, setMaterials] = useState<Material[]>([]);
  const [selectedMaterial, setSelectedMaterial] = useState<Material | null>(null);
  const [questions, setQuestions] = useState<Question[]>([]);
  const [loading, setLoading] = useState(false);

  const handleSelectSubject = async (subject: Subject) => {
    setSelectedSubject(subject);
    setSelectedMaterial(null);
    setQuestions([]);
    const res = await fetch(`/api/materials?subject=${subject.id}&kelas=${subject.kelas}`);
    if (res.ok) {
      const json = await res.json();
      setMaterials(json.data ?? []);
    }
  };

  const handleSelectMaterial = async (material: Material) => {
    setSelectedMaterial(material);
    setLoading(true);
    setQuestions([]);
    const res = await fetch(`/api/guru/questions?material_id=${material.id}`);
    if (res.ok) {
      const json = await res.json();
      setQuestions(json.data ?? []);
    }
    setLoading(false);
  };

  return (
    <div className="p-6 max-w-5xl mx-auto">
      <h1 className="text-2xl font-bold text-slate-800 mb-6">📚 Bank Soal</h1>

      {/* Pilih Mata Pelajaran */}
      <div className="mb-6">
        <p className="text-sm font-semibold text-slate-500 uppercase mb-2">Mata Pelajaran</p>
        <div className="flex flex-wrap gap-2">
          {subjects.map((s) => (
            <button
              key={s.id}
              onClick={() => handleSelectSubject(s)}
              className={`px-4 py-2 rounded-lg text-sm font-semibold border transition-colors ${
                selectedSubject?.id === s.id
                  ? 'bg-indigo-600 text-white border-indigo-600'
                  : 'bg-white text-slate-700 border-slate-200 hover:border-indigo-300'
              }`}
            >
              {s.icon} {s.nama} <span className="opacity-60 text-xs">Kls {s.kelas}</span>
            </button>
          ))}
        </div>
      </div>

      {/* Pilih Materi */}
      {selectedSubject && materials.length > 0 && (
        <div className="mb-6">
          <p className="text-sm font-semibold text-slate-500 uppercase mb-2">Materi</p>
          <div className="flex flex-wrap gap-2">
            {materials.map((m) => (
              <button
                key={m.id}
                onClick={() => handleSelectMaterial(m)}
                className={`px-4 py-2 rounded-lg text-sm font-medium border transition-colors ${
                  selectedMaterial?.id === m.id
                    ? 'bg-emerald-600 text-white border-emerald-600'
                    : 'bg-white text-slate-700 border-slate-200 hover:border-emerald-300'
                }`}
              >
                {m.urutan}. {m.judul}
              </button>
            ))}
          </div>
        </div>
      )}

      {/* Daftar Soal */}
      {selectedMaterial && (
        <div>
          <div className="flex items-center justify-between mb-4">
            <h2 className="text-lg font-bold text-slate-800">
              Soal — {selectedMaterial.judul}
            </h2>
            <span className="text-sm text-slate-500 bg-slate-100 px-3 py-1 rounded-full font-medium">
              {loading ? '...' : `${questions.length} soal`}
            </span>
          </div>

          {loading && <p className="text-slate-400 text-center py-12">Memuat soal...</p>}

          {!loading && questions.length === 0 && (
            <div className="text-center py-12 bg-white rounded-xl border border-dashed border-slate-200">
              <p className="text-4xl mb-2">📭</p>
              <p className="text-slate-500">Belum ada soal untuk materi ini.</p>
            </div>
          )}

          {!loading && questions.length > 0 && (
            <div className="space-y-4">
              {questions.map((q, i) => (
                <div key={q.id} className="bg-white rounded-xl border border-slate-200 shadow-sm p-5">
                  <div className="flex items-start justify-between gap-4 mb-3">
                    <p className="font-semibold text-slate-800">
                      <span className="text-slate-400 mr-2">{i + 1}.</span>{q.soal}
                    </p>
                    <div className="flex gap-2 shrink-0">
                      <span className={`text-xs px-2 py-0.5 rounded-full font-semibold ${LEVEL_COLOR[q.level]}`}>
                        {LEVEL_LABEL[q.level]}
                      </span>
                      <span className="text-xs px-2 py-0.5 rounded-full bg-slate-100 text-slate-600 font-medium">
                        {q.tipe}
                      </span>
                      <span className="text-xs px-2 py-0.5 rounded-full bg-amber-50 text-amber-700 font-semibold">
                        +{q.xp} XP
                      </span>
                    </div>
                  </div>

                  {/* Pilihan */}
                  <div className="grid grid-cols-1 sm:grid-cols-2 gap-2 mb-3">
                    {(Array.isArray(q.pilihan) ? q.pilihan : []).map((p, pi) => {
                      const isAnswer = p === q.jawaban_benar;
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
                  {q.explanation && (
                    <p className="text-sm text-slate-500 bg-blue-50 border border-blue-100 rounded-lg px-3 py-2">
                      💡 {q.explanation}
                    </p>
                  )}
                </div>
              ))}
            </div>
          )}
        </div>
      )}
    </div>
  );
}