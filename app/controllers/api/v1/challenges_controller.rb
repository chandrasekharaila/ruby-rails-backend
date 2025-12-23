module Api
    module V1
        class ChallengesController < ApplicationController
            before_action :set_challenge, only: %i[show update destroy]
            def index
                @challenges = Challenge.all
                if @challenges
                    render json: {
                        message: "data fetched successfully",
                        data: @challenges
                    }, status: :ok
                end
            end

            def create
                @challenge = Challenge.new(challenge_params)
                if @challenge.save
                    render json: {message: "Challenge created sucessfully", data: @challenge}, status: :created
                else
                    render json: {message: "Challenge not created", data: @challenge.errors}, status: :unprocessable_entity
                end
            end


            def show 
                # @challenge = Challenge.find(params[:id])
                if @challenge
                    render json: {message: "challenge fetched successfully", data: @challenge}, status: :ok
                else
                    render json: {message: "challenge not found", data: @challenge.errors}, status: :unprocessable_entity
                end
            end

            def update
                # @challenge = Challenge.find(params[:id])
                if @challenge.update(update_params)
                    render json: {message: "challenge updated successfully", data: @challenge}, status: :ok
                else
                    render json: {message: "challenge not found", data: @challenge.errors}, status: :unprocessable_entity
                end
            end

            def destroy
                # @challenge = Challenge.find(params[:id])
                unless @challenge
                    render json: {message: "Challenge not found", data: @challenge.errors}, status: :not_found
                else
                    @challenge.destroy
                    render json: {message: "Challenge deleted successfully"}, status: :ok
                end
            end


            private
            def challenge_params
                params.expect(challenge: [:title , :description , :start_date , :end_date])
            end

            def update_params
                params.expect(challenge: [:description, :end_date])
            end

            def set_challenge
                @challenge = Challenge.find(params[:id])
            end


        end
    end
end
