class GamesController < ApplicationController
  def unplayed
    @games = Game.where(status: :unplayed).order(created_at: :desc)
    render :index
  end

  def played
    @games = Game.where.not(status: :unplayed).order(created_at: :desc)
    render :index
  end

  def new
    @game = Game.new
  end

  def show
    @game = Game.find(params[:id])
  end

  def create
    @game = Game.new(game_params)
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

  private

  def game_params
    params.require(:game).permit(:title, :url, :description, :image)
  end

  def play_record_params
    params.require(:game).permit(:playtime, :diary, :status)
  end
end
