'use client';
import { useState } from 'react';
import { Subject, Material, Question } from './utils/type';
import QuestionList from './components/QuestionList';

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

          <QuestionList questions={questions} loading={loading} />
        </div>
      )}
    </div>
  );
}
