class FeedbackItem {
  final String nama;
  final String nim;
  final String fakultas;
  final Map<String, bool> fasilitas;
  final double nilaiKepuasan;
  final String jenisFeedback;
  final bool setujuSK;

  FeedbackItem({
    required this.nama,
    required this.nim,
    required this.fakultas,
    required this.fasilitas,
    required this.nilaiKepuasan,
    required this.jenisFeedback,
    required this.setujuSK,
  });
}