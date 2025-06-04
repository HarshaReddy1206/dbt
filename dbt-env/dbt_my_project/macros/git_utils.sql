{% macro get_git_commit_hash() %}
    {{ return(env_var("GIT_COMMIT_HASH")) }}
{% endmacro %}

{% macro get_git_branch() %}
    {{ return(env_var("GIT_BRANCH")) }}
{% endmacro %}

{% macro get_git_author() %}
    {{ return(env_var("GIT_COMMIT_AUTHOR")) }}
{% endmacro %}
