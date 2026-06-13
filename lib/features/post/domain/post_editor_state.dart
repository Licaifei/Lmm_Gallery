class PostEditorState {
  const PostEditorState({
    this.content = '',
    this.assetIds = const [],
  });

  final String content;
  final List<String> assetIds;

  bool get canPublish => content.trim().isNotEmpty || assetIds.isNotEmpty;

  PostEditorState copyWith({
    String? content,
    List<String>? assetIds,
  }) {
    return PostEditorState(
      content: content ?? this.content,
      assetIds: assetIds ?? this.assetIds,
    );
  }
}
