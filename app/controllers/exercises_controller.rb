class ExercisesController < ApplicationController
  def index
    matching_exercises = Exercise.all

    @list_of_exercises = matching_exercises.order({ :created_at => :desc })

    render({ :template => "exercise_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_exercises = Exercise.where({ :id => the_id })
    @the_exercise = matching_exercises.at(0)

    render({ :template => "exercise_templates/show" })
  end

  def new_form
    render({ :template => "exercise_templates/new_form" })
  end

  def create_row
    the_exercise = Exercise.new
    the_exercise.title = params.fetch("query_title")
    the_exercise.fitness_targeted = params.fetch("query_fitness_targeted")
    the_exercise.equipment = params.fetch("query_equipment")
    the_exercise.difficulty = params.fetch("query_difficulty")
    the_exercise.instructions = params.fetch("query_instructions")

    the_exercise.save

    redirect_to("/exercises")
  end

  def edit_form
    the_id = params.fetch("path_id")

    matching_exercises = Exercise.where({ :id => the_id })
    @the_exercise = matching_exercises.at(0)

    render({ :template => "exercise_templates/edit_form" })
  end

  def update_row
    the_id = params.fetch("path_id")

    matching_exercises = Exercise.where({ :id => the_id })
    the_exercise = matching_exercises.at(0)

    the_exercise.title = params.fetch("query_title")
    the_exercise.fitness_targeted = params.fetch("query_fitness_targeted")
    the_exercise.equipment = params.fetch("query_equipment")
    the_exercise.difficulty = params.fetch("query_difficulty")
    the_exercise.instructions = params.fetch("query_instructions")

    the_exercise.save

    redirect_to("/exercises/#{the_exercise.id}")
  end

  def destroy_row
    the_id = params.fetch("path_id")

    matching_exercises = Exercise.where({ :id => the_id })
    the_exercise = matching_exercises.at(0)

    the_exercise.destroy

    redirect_to("/exercises")
  end
end
