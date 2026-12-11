variable "storage_class" {
  default     = "gp2"
  description = "Storage Class to use for Persistence"
}

variable "nginx_name" {
  default     = "nginx"
  description = "Release name for the installed helm chart"
}

variable "ingress_nginx_enable" {
  type        = bool
  default     = true
  description = "Enable or disable the installation of the ingress-nginx Helm chart"
}

variable "nginx_yml_file" {
  default = null
}

variable "nginx_min_replicas" {
  default     = 2
  description = "Minimum number of Nginx Replicas"
}

variable "nginx_max_replicas" {
  default     = 11
  description = "Maximum number of Nginx Replicas"
}

variable "cert_manager_email" {
  default     = null
  description = "Your email address to use for cert manager"
}

variable "cert_manager_enable" {
  description = "Enable or disable cert-manager installation"
  type        = bool
  default     = true
}

variable "datadog_api_key" {
  default     = ""
  description = "The API key for datadog"
}

variable "datadog_values" {
  default     = ""
  description = "Values for datadog helm chart"
}

variable "datadog_values_extra" {
  type        = string
  default     = null
  description = "Path to extra values YAML file for Datadog Helm chart"
}

variable "grafana_enabled" {
  default     = false
  description = "Enable grafana"
}

variable "grafana_admin_user" {
  default     = "opszero"
  description = "The User name of Grafana for login Dashboard"
}

variable "grafana_admin_password" {
  default     = ""
  description = "The Password of Grafana for login Dashboard"
}

variable "grafana_metrics_enabled" {
  default     = false
  description = "Expose Grafana's /metrics endpoint. Disabled by default because it discloses the Grafana version."
}

variable "grafana_ingress_enabled" {
  default     = false
  description = "Enable grafana ingress"
}

variable "grafana_ingress_class_name" {
  default     = "nginx"
  description = "Ingress class name for Grafana"
}

variable "grafana_ingress_hosts" {
  default     = []
  description = "Add grafana ingress hosts"
}

variable "grafana_google_auth_client_id" {
  default     = ""
  description = "Add Google Auth client id"
}

variable "grafana_google_auth_client_secret" {
  default     = ""
  description = "Add Google Auth client secret"
}

variable "grafana_persistence_storage" {
  default     = true
  description = "Enable persistence storage for Grafana"
}

variable "grafana_extra_yml" {
  default     = null
  description = "Grafana Datasources as Yaml"
}



variable "grafana_efs_enable" {
  default     = false
  description = "Enable EFS storage for Grafana"
}
variable "grafana_efs_storage_class_name" {
  default     = "gp2"
  description = "If EFS is needed pass EFS storage class, but make sure efs and efs driver deployed"
}

variable "grafana_datasources" {
  type = list(object({
    name      = string
    type      = string
    url       = string
    access    = string
    isDefault = bool
  }))
  default = [
    #     {
    #       name      = "Postgres"
    #       type      = "postgres"
    #       url       = "postgresql://user:password@postgres-server.database.svc.cluster.local:5432/dbname"
    #       access    = "proxy"
    #       isDefault = false
    #     },
    #     {
    #       name      = "Loki"
    #       type      = "loki"
    #       url       = "http://loki-server.loki.svc.cluster.local"
    #       access    = "proxy"
    #       isDefault = false # This should be false
    #     }
  ]
}

#loki
variable "grafana_loki_enabled" {
  default     = false
  description = "Enable grafana loki"
}
variable "loki_allowed_apps" {
  description = "Allowed Kubernetes apps for Loki log collection"
  type        = list(string)

  default = []
}

variable "grafana_loki_yml_file" {
  default = null
}
variable "otel_yml_file" {
  default = null
}


variable "grafana_loki_bucket_name" {
  type        = string
  default     = ""
  description = "Name for the S3 bucket"
}

variable "prometheus_retention" {
  description = "Prometheus data retention period"
  default     = "7d"
}

variable "prometheus_persistent_volume_size" {
  description = "Prometheus persistent volume size"
  default     = "16Gi"
}

variable "prometheus_persistent_volume_existing_claim" {
  description = "Prometheus existing persistent volume claim name"
  default     = ""
}

variable "prometheus_alertmanager_persistence_enabled" {
  description = "Enable persistence storage for Prometheus Alertmanager"
  default     = false
}

variable "prometheus_persistence_storage" {
  default     = false
  description = "Enable persistence storage for Prometheus"
}

variable "prometheus_additional_scrape_configs" {
  type = list(object({
    job_name        = string
    targets         = list(string)
    scrape_interval = string
    metrics_path    = string
  }))
  default     = []
  description = "Add additional scrape for configuration for prometheus if needed"
}

variable "pushgateway_ingress_host" {
  default     = []
  description = "List of hosts for prometheus push gateway ingress"
}

variable "prometheus_enabled" {
  default     = true
  description = "Enable prometheus"
}

variable "cert_manager_leader_election_namespace" {
  default     = "cert-manager"
  description = "The namespace used for the leader election lease. Change to cert-manager for GKE Autopilot"
}

variable "cert_manager_resources" {
  type = map(object({
    cpu    = string
    memory = string
  }))
  default = null # You can set a default value if needed
}

variable "cert_manager_version" {
  description = "The version of the Cert-Manager Helm chart to be deployed, used for automating the issuance and renewal of TLS certificates."
  default     = "1.16.3"
}

variable "kubecost_enabled" {
  description = "A boolean to enable or disable the deployment of Kubecost, a tool for monitoring and managing Kubernetes cost and resource usage."
  default     = false
}

variable "datadog_version" {
  description = "The version of the Datadog Helm chart to be deployed, used for monitoring, security, and observability in Kubernetes environments."
  default     = "3.88.3"
}

variable "grafana_version" {
  description = "The version of the Grafana Helm chart to be deployed, used for data visualization and monitoring dashboards."
  default     = "8.8.5"
}

variable "keda_version" {
  description = "The version of the KEDA Helm chart to be deployed, used for Kubernetes-based Event-Driven Autoscaling."
  default     = "2.16.1"
}

variable "kubecost_version" {
  description = "The version of the Kubecost Helm chart to be deployed, used for Kubernetes cost management and optimization."
  default     = "2.5.3"
}

variable "loki_version" {
  description = "The version of the Loki Helm chart to be deployed, used for log aggregation and analysis."
  default     = "6.25.0"
}

variable "promtail_version" {
  description = "The version of the Promtail Helm chart to be deployed, used as a log collector to send logs to Loki."
  default     = "6.16.6"
}

variable "ingress_nginx_version" {
  description = "The version of the Ingress-NGINX Helm chart to be deployed, used for managing ingress traffic in Kubernetes."
  default     = "4.12.1"
}

variable "opentelemetry_collector_version" {
  description = "The version of the OpenTelemetry Collector Helm chart to be deployed, used for collecting telemetry data (logs, metrics, and traces) from various sources."
  default     = "0.115.0"
}

variable "prometheus_version" {
  description = "The version of the Prometheus Helm chart to be deployed, used for monitoring and alerting in Kubernetes."
  default     = "27.1.0"
}

variable "loki_yml_file" {
  description = "Path to custom Loki YAML file"
  type        = string
  default     = null
}

variable "nginx_inc_enable" {
  description = "Install F5 NGINX Ingress Controller (replacement for archived ingress-nginx)"
  type        = bool
  default     = false
}

variable "nginx_inc_version" {
  description = "Helm chart version of F5 NGINX Ingress Controller"
  type        = string
  default     = "2.9.0"
}

variable "nginx_inc_yml_file" {
  description = "Optional custom values file for F5 NGINX Ingress Controller"
  type        = string
  default     = null
}

variable "nginx_inc_service_annotations" {
  description = "Annotations for the F5 NGINX Ingress Controller LoadBalancer service (cloud-specific, e.g. AWS NLB settings or Azure load balancer options)"
  type        = map(string)
  default     = {}
}

variable "kubeconfig_path" {
  description = "Kubeconfig used by the kubectl local-exec steps (cert-manager ClusterIssuers). Set it to the same file your kubernetes/helm providers use; when null, kubectl uses its default config and current context."
  type        = string
  default     = null
}

variable "kube_context" {
  description = "kubectl context for the local-exec steps (cert-manager ClusterIssuers). When null, the kubeconfig's current context is used."
  type        = string
  default     = null
}
