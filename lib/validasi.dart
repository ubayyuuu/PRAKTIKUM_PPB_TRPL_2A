String? galatJudul(String? nilai) {
  if (nilai == null || nilai.trim().isEmpty) {
    return 'Judul wajib diisi';
  }
  if (nilai.trim().length < 3) {
    return 'Judul minimal 3 karakter';
  }
  return null;
}
