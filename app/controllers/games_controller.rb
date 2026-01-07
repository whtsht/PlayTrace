class GamesController < ApplicationController
  def unplayed
    @games = Game.where(status: :unplayed).order(created_at: :desc)
    render :index
  end

  def played
    @games = Game.where.not(status: :unplayed).order(created_at: :desc)
    render :index
  end

  def dashboard
    @total_games = Game.count
    @unplayed_count = Game.where(status: :unplayed).count
    @played_count = Game.where(status: :played).count
    @replay_soon_count = Game.where(status: :replay_soon).count
    @replay_someday_count = Game.where(status: :replay_someday).count

    @total_playtime = Game.sum(:playtime) || 0
    @average_playtime = Game.where.not(playtime: nil).average(:playtime)&.round(1) || 0
    @max_playtime = Game.maximum(:playtime) || 0

    @recent_games = Game.order(created_at: :desc).limit(5)

    @progress_percentage = @total_games > 0 ? ((@played_count.to_f / @total_games) * 100).round(1) : 0

    @daily_game_counts = Game.group("DATE(created_at)")
                            .order("DATE(created_at)")
                            .count
                            .transform_keys { |date| Date.parse(date.to_s).strftime("%m/%d") }
                            .to_a
                            .last(30)
  end

  def new
    @game = Game.new
  end

  def show
    @game = Game.find(params[:id])
  end

  def create
    @game = Game.new(game_params)

    if params[:game][:image].blank? && params[:auto_fill_image_url].present?
      begin
        require "open-uri"
        image_io = URI.open(params[:auto_fill_image_url])
        filename = File.basename(URI.parse(params[:auto_fill_image_url]).path) rescue "icon.jpg"
        @game.image.attach(io: image_io, filename: filename)
      rescue
        # TODO: 画像の取得に失敗した場合の処理を追加するか検討
      end
    end

    if @game.save
      redirect_to unplayed_games_path, notice: "Game was successfully created."
    else
      render :new
    end
  end

  def edit_play_record
    @game = Game.find(params[:id])
    @game.status = :replay_soon
  end

  def update_play_record
    @game = Game.find(params[:id])
    @game.status = :played
    if @game.update(play_record_params)
      redirect_to @game, notice: "プレイ記録が保存されました。"
    else
      render :edit_play_record
    end
  end

  def destroy
    @game = Game.find(params[:id])
    @game.destroy
    redirect_to unplayed_games_path, notice: "ゲームが削除されました。"
  end

  # TODO: 文字化けする
  # https://play.google.com/store/apps/details?id=com.hidea.cat&hl=ja
  def auto_fill_from_url
    require "open-uri"
    require "nokogiri"

    url = params[:url]

    begin
      doc = Nokogiri::HTML(URI.open(url))

      title = doc.at('meta[property="og:title"]')&.[]("content") ||
              doc.at("title")&.text&.strip

      description = doc.at('meta[property="og:description"]')&.[]("content") ||
                    doc.at('meta[name="description"]')&.[]("content")

      image_url = doc.at('meta[property="og:image"]')&.[]("content") ||
                  doc.at('link[rel="icon"]')&.[]("href") ||
                  doc.at('link[rel="shortcut icon"]')&.[]("href")

      image_url = to_absolute_image_url(url, image_url)

      render json: {
        success: true,
        title: title,
        description: description,
        image_url: image_url
      }
    rescue => e
      render json: {
        success: false,
        error: "情報を取得できませんでした。"
      }
    end
  end

  def pick_games
    # ゲームを選ぶ画面表示用
  end

  def pick_unplayed
    @game = Game.pick_unplayed
    if @game
      render partial: "pick_result_frame", locals: { game: @game }
    else
      render partial: "pick_no_result_frame", locals: {
        message: "未プレイのゲームがありません。"
      }
    end
  end

  def to_absolute_image_url(url, image_url)
    if image_url && !image_url.start_with?("http")
      uri = URI.parse(url)
      base_url = "#{uri.scheme}://#{uri.host}"
      image_url = URI.join(base_url, image_url).to_s
    end
    image_url
  end

  private

  def game_params
    params.require(:game).permit(:title, :url, :description, :image)
  end

  def play_record_params
    params.require(:game).permit(:playtime, :diary, :status)
  end
end
