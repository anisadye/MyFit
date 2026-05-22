class ClassLogsController < ApplicationController
  def index
    matching_class_logs = ClassLog.all

    @list_of_class_logs = matching_class_logs.order({ :created_at => :desc })

    render({ :template => "class_log_templates/index" })
  end

  def my_index
    the_user_id = current_user.id

    matching_class_logs = ClassLog.where({ :user_id => the_user_id })

    @list_of_class_logs = matching_class_logs.order({ :created_at => :desc })

    render({ :template => "class_log_templates/my_index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_class_logs = ClassLog.where({ :id => the_id })

    @the_class_log = matching_class_logs.at(0)

    render({ :template => "class_log_templates/show" })
  end

  def create
    the_class_log = ClassLog.new
    the_class_log.user_id = params.fetch("query_user_id")
    the_class_log.class_id = params.fetch("query_class_id")
    the_class_log.date_attended = params.fetch("query_date_attended")
    the_class_log.notes = params.fetch("query_notes")

    if the_class_log.valid?
      the_class_log.save
      redirect_to("/class_logs", { :notice => "Class log created successfully." })
    else
      redirect_to("/class_logs", { :alert => the_class_log.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_class_log = ClassLog.where({ :id => the_id }).at(0)

    the_class_log.user_id = params.fetch("query_user_id")
    the_class_log.class_id = params.fetch("query_class_id")
    the_class_log.date_attended = params.fetch("query_date_attended")
    the_class_log.notes = params.fetch("query_notes")

    if the_class_log.valid?
      the_class_log.save
      redirect_to("/class_logs/#{the_class_log.id}", { :notice => "Class log updated successfully." } )
    else
      redirect_to("/class_logs/#{the_class_log.id}", { :alert => the_class_log.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_class_log = ClassLog.where({ :id => the_id }).at(0)

    the_class_log.destroy

    redirect_to("/class_logs", { :notice => "Class log deleted successfully." } )
  end
end
