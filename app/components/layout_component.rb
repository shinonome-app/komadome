# frozen_string_literal: true

# 静的サイトのレイアウト用
class LayoutComponent < ViewComponent::Base
  attr_reader :title, :bgcolor, :open_graph

  # open_graph: リンクを共有したときに出る内容 (Open Graph のタグ)。{ url:, title:, image: } を渡したページだけに出す
  def initialize(title: nil, bgcolor: nil, open_graph: nil)
    super
    @title = title || '青空文庫'
    @bgcolor = bgcolor || 'bg-sky-50'
    @open_graph = open_graph
  end

  private

  def content_security_policy_nonce = nil
  def content_security_policy? = false
end
