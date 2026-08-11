export type Question = {
  id: string;
  material_id: string;
  question: string;
  options: string[];
  answer_key: string;
  explanation: string | null;
  difficulty: number;
  created_at: string;
  updated_at: string | null;
};

export type Subject = {
  id: string;
  nama: string;
  kelas: number;
  icon: string;
};

export type Material = {
  id: string;
  judul: string;
  urutan: number;
};
