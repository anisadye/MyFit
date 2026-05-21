class FitnessClassesController < ApplicationController
  def index
    matching_fitness_classes = FitnessClass.all

    @list_of_fitness_classes = matching_fitness_classes.order({ :created_at => :desc })

    render({ :template => "fitness_class_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_fitness_classes = FitnessClass.where({ :id => the_id })

    @the_fitness_class = matching_fitness_classes.at(0)

    render({ :template => "fitness_class_templates/show" })
  end

  def create
    the_fitness_class = FitnessClass.new
    the_fitness_class.title = params.fetch("query_title")
    the_fitness_class.instructor = params.fetch("query_instructor")
    the_fitness_class.description = params.fetch("query_description")
    the_fitness_class.category = params.fetch("query_category")
    the_fitness_class.duration_min = params.fetch("query_duration_min")

    if the_fitness_class.valid?
      the_fitness_class.save
      redirect_to("/fitness_classes", { :notice => "Fitness class created successfully." })
    else
      redirect_to("/fitness_classes", { :alert => the_fitness_class.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_fitness_class = FitnessClass.where({ :id => the_id }).at(0)

    the_fitness_class.title = params.fetch("query_title")
    the_fitness_class.instructor = params.fetch("query_instructor")
    the_fitness_class.description = params.fetch("query_description")
    the_fitness_class.category = params.fetch("query_category")
    the_fitness_class.duration_min = params.fetch("query_duration_min")

    if the_fitness_class.valid?
      the_fitness_class.save
      redirect_to("/fitness_classes/#{the_fitness_class.id}", { :notice => "Fitness class updated successfully." } )
    else
      redirect_to("/fitness_classes/#{the_fitness_class.id}", { :alert => the_fitness_class.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_fitness_class = FitnessClass.where({ :id => the_id }).at(0)

    the_fitness_class.destroy

    redirect_to("/fitness_classes", { :notice => "Fitness class deleted successfully." } )
  end
end
