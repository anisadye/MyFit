Rails.application.routes.draw do
  devise_for( :users)
  post("/update_account_names", { :controller => "pages", :action => "update_account_names" })

  # Routes for the Fitness class resource:

  # HOMEPAGE
  get("/", { :controller => "pages", :action => "home" })

  get("/my_saved_plans", { :controller => "user_saved_plans", :action => "my_index" })
  get("/my_workout_logs", { :controller => "workout_logs", :action => "my_index" })
  get("/my_class_logs", { :controller => "class_logs", :action => "my_index" })
  get("/sign_out", { :controller => "pages", :action => "sign_out_user" })

  # CREATE
  post("/insert_fitness_class", { :controller => "fitness_classes", :action => "create" })

  # READ
  get("/fitness_classes", { :controller => "fitness_classes", :action => "index" })

  get("/fitness_classes/:path_id", { :controller => "fitness_classes", :action => "show" })

  # UPDATE

  post("/modify_fitness_class/:path_id", { :controller => "fitness_classes", :action => "update" })

  # DELETE
  get("/delete_fitness_class/:path_id", { :controller => "fitness_classes", :action => "destroy" })

  #------------------------------

  # Routes for the Class log resource:

  # CREATE
  post("/insert_class_log", { :controller => "class_logs", :action => "create" })

  # READ
  get("/class_logs", { :controller => "class_logs", :action => "index" })

  get("/class_logs/:path_id", { :controller => "class_logs", :action => "show" })

  # UPDATE

  post("/modify_class_log/:path_id", { :controller => "class_logs", :action => "update" })

  # DELETE
  get("/delete_class_log/:path_id", { :controller => "class_logs", :action => "destroy" })

  #------------------------------

  # Routes for the Workout log exercise resource:

  # CREATE
  get("/my_workout_log_exercises", { :controller => "workout_log_exercises", :action => "my_index" })
  get("/new_workout_log_exercise", { :controller => "workout_log_exercises", :action => "new_form" })
  post("/insert_workout_log_exercise", { :controller => "workout_log_exercises", :action => "create_row" })

  # READ
  get("/workout_log_exercises", { :controller => "workout_log_exercises", :action => "index" })

  get("/workout_log_exercises/:path_id", { :controller => "workout_log_exercises", :action => "show" })

  # UPDATE
  post("/modify_workout_log/:path_id", { :controller => "workout_logs", :action => "update_row" })

  post("/modify_workout_log_exercise/:path_id", { :controller => "workout_log_exercises", :action => "update_row" })
  get("/workout_log_exercises/:path_id/edit", { :controller => "workout_log_exercises", :action => "edit_form" })

  # DELETE
  get("/delete_workout_log_exercise/:path_id", { :controller => "workout_log_exercises", :action => "destroy_row" })





  #------------------------------

  # Routes for the Workout log resource:

  get("/my_workout_logs", { :controller => "workout_logs", :action => "my_index" })

  # CREATE
  post("/insert_workout_log", { :controller => "workout_logs", :action => "create" })

  # READ
  get("/workout_logs", { :controller => "workout_logs", :action => "index" })

  get("/workout_logs/:path_id", { :controller => "workout_logs", :action => "show" })

  # UPDATE
  get("/workout_logs/:path_id/edit", { :controller => "workout_logs", :action => "edit_form" })
  post("/modify_workout_log/:path_id", { :controller => "workout_logs", :action => "update_row" })

  # DELETE
  get("/delete_workout_log/:path_id", { :controller => "workout_logs", :action => "destroy_row" })




  #------------------------------

  # Routes for the Exercise resource:

  # CREATE
  get("/new_exercise", { :controller => "exercises", :action => "new_form" })
  post("/insert_exercise", { :controller => "exercises", :action => "create_row" })

  # READ
  get("/exercises", { :controller => "exercises", :action => "index" })

  get("/exercises/:path_id", { :controller => "exercises", :action => "show" })

  # UPDATE

  get("/exercises/:path_id/edit", { :controller => "exercises", :action => "edit_form" })
  post("/modify_exercise/:path_id", { :controller => "exercises", :action => "update_row" })

  # DELETE
  get("/delete_exercise/:path_id", { :controller => "exercises", :action => "destroy_row" })


  #------------------------------

  # Routes for the Plan exercise resource:


  # CREATE
  post("/insert_plan_exercise", { :controller => "plan_exercises", :action => "create" })

  # READ
  get("/plan_exercises", { :controller => "plan_exercises", :action => "index" })

  get("/plan_exercises/:path_id", { :controller => "plan_exercises", :action => "show" })
  get("/workout_plans/:path_id/new_plan_exercise", { :controller => "plan_exercises", :action => "new_form_for_workout_plan" })


  # UPDATE

  post("/modify_plan_exercise/:path_id", { :controller => "plan_exercises", :action => "update_row" })
  get("/plan_exercises/:path_id/edit", { :controller => "plan_exercises", :action => "edit_form" })

  # DELETE
  get("/delete_plan_exercise/:path_id", { :controller => "plan_exercises", :action => "destroy_row" })


  #------------------------------

  # Routes for the Workout plan resource:
  get("/workout_plans/:path_id/new_plan_exercise", { :controller => "plan_exercises", :action => "new_form_for_workout_plan" })


  # CREATE
  post("/insert_workout_plan", { :controller => "workout_plans", :action => "create_row" })
  get("/new_workout_plan", { :controller => "workout_plans", :action => "new_form" })


  # READ
  get("/workout_plans", { :controller => "workout_plans", :action => "index" })

  get("/workout_plans/:path_id", { :controller => "workout_plans", :action => "show" })
  post("/insert_plan_exercise_from_workout_plan/:path_id", { :controller => "plan_exercises", :action => "create_from_workout_plan" })


  # UPDATE
  get("/workout_plans/:path_id/edit", { :controller => "workout_plans", :action => "edit_form" })
  post("/modify_workout_plan/:path_id", { :controller => "workout_plans", :action => "update_row" })

  post("/save_workout_plan/:the_workout_plan_id", { :controller => "user_saved_plans", :action => "create_from_workout_plan" })
  post("/unsave_workout_plan/:the_workout_plan_id", { :controller => "user_saved_plans", :action => "destroy_from_workout_plan" })

  # DELETE
  get("/delete_workout_plan/:path_id", { :controller => "workout_plans", :action => "destroy_row" })


  #------------------------------

  # Routes for the User saved plan resource:

  # CREATE
  post("/save_workout_plan/:the_workout_plan_id", { :controller => "user_saved_plans", :action => "create_from_workout_plan" })
  post("/insert_user_saved_plan", { :controller => "user_saved_plans", :action => "create" })

  # READ
  get("/user_saved_plans", { :controller => "user_saved_plans", :action => "index" })

  get("/user_saved_plans/:path_id", { :controller => "user_saved_plans", :action => "show" })

  # UPDATE

  post("/modify_user_saved_plan/:path_id", { :controller => "user_saved_plans", :action => "update" })

  # DELETE
  post("/unsave_workout_plan/:the_workout_plan_id", { :controller => "user_saved_plans", :action => "destroy_from_workout_plan" })
  get("/delete_user_saved_plan/:path_id", { :controller => "user_saved_plans", :action => "destroy" })

  #------------------------------

  # Routes for the User resource:

  # CREATE
  post("/insert_user", { :controller => "users", :action => "create" })

  # READ
  get("/users", { :controller => "users", :action => "index" })

  get("/users/:path_id", { :controller => "users", :action => "show" })

  # UPDATE

  post("/modify_user/:path_id", { :controller => "users", :action => "update" })

  # DELETE
  get("/delete_user/:path_id", { :controller => "users", :action => "destroy" })

  #------------------------------

  # This is a blank app! Pick your first screen, build out the RCAV, and go from there. E.g.:
  # get("/your_first_screen", { :controller => "pages", :action => "first" })
end
