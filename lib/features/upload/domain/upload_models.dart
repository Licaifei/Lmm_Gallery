enum UploadDraftStatus {
  ready,
  livePhotoPaired,
  failed,
}

class UploadAssetDraft {
  const UploadAssetDraft({
    required this.fileName,
    required this.sizeLabel,
    required this.kindLabel,
    required this.status,
    this.companionFileName,
  });

  final String fileName;
  final String sizeLabel;
  final String kindLabel;
  final UploadDraftStatus status;
  final String? companionFileName;

  bool get isLivePhoto => companionFileName != null;
  bool get canRetry => status == UploadDraftStatus.failed;

  String get statusLabel {
    switch (status) {
      case UploadDraftStatus.ready:
        return '已就绪';
      case UploadDraftStatus.livePhotoPaired:
        return 'Live Photo 已配对';
      case UploadDraftStatus.failed:
        return '上传失败';
    }
  }
}

const uploadOriginalMockDrafts = <UploadAssetDraft>[
  UploadAssetDraft(
    fileName: 'IMG_20260613_0830.JPG',
    sizeLabel: '8.4 MB',
    kindLabel: 'JPG 原图',
    status: UploadDraftStatus.ready,
  ),
  UploadAssetDraft(
    fileName: 'IMG_20260613_0912.HEIC',
    companionFileName: 'IMG_20260613_0912.MOV',
    sizeLabel: '14.8 MB + 6.2 MB',
    kindLabel: 'Live Photo',
    status: UploadDraftStatus.livePhotoPaired,
  ),
  UploadAssetDraft(
    fileName: 'IMG_20260613_1024.PNG',
    sizeLabel: '21.3 MB',
    kindLabel: 'PNG 原图',
    status: UploadDraftStatus.failed,
  ),
];
