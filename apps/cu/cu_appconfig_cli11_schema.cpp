/*
 *
 * Copyright 2021-2024 Software Radio Systems Limited
 *
 * This file is part of srsRAN.
 *
 * srsRAN is free software: you can redistribute it and/or modify
 * it under the terms of the GNU Affero General Public License as
 * published by the Free Software Foundation, either version 3 of
 * the License, or (at your option) any later version.
 *
 * srsRAN is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU Affero General Public License for more details.
 *
 * A copy of the GNU Affero General Public License can be found in
 * the LICENSE file in the top-level directory of this distribution
 * and at http://www.gnu.org/licenses/.
 *
 */

#include "cu_appconfig_cli11_schema.h"
#include "apps/services/buffer_pool/buffer_pool_appconfig_cli11_schema.h"
#include "apps/services/logger/logger_appconfig_cli11_schema.h"
#include "cu_appconfig.h"
#include "srsran/support/cli11_utils.h"
#include "CLI/CLI11.hpp"

using namespace srsran;

#ifdef JBPF_ENABLED

static void configure_cli11_jbpf_args(CLI::App& app, jbpf_appconfig& config)
{
  app.add_option("--jbpf_enable_ipc", config.jbpf_ipc_enabled, "jbpf mode [0: Standalone mode 1: IPC mode]")
      ->capture_default_str()->check(CLI::Range(0,1));
  app.add_option("--jbpf_standalone_io_out_ip", config.jbpf_standalone_io_out_ip, "Standalone mode IO output IP")
      ->capture_default_str();
  app.add_option("--jbpf_standalone_io_out_port", config.jbpf_standalone_io_out_port, "Standalone mode IO out port")
      ->capture_default_str()->check(CLI::Range(0, 65535));
  app.add_option("--jbpf_standalone_io_in_port", config.jbpf_standalone_io_in_port, "Standalone mode IO in port")
      ->capture_default_str()->check(CLI::Range(0, 65535));
  app.add_option("--jbpf_standalone_io_cpu", config.jbpf_standalone_io_cpu, "Standalone mode IO thread CPU id")
      ->capture_default_str();
  app.add_option("--jbpf_standalone_io_policy", config.jbpf_standalone_io_policy, 
      "Standalone IO thread CPU scheduling policy [0 : SCHED_OTHER, 1 : SCHED_FIFO]")
      ->capture_default_str()->check(CLI::Range(0, 1));
  app.add_option("--jbpf_standalone_io_priority", config.jbpf_standalone_io_priority, 
      "Standalone mode IO thread CPU scheduling priority")
      ->capture_default_str()->check(CLI::Range(0, 99));
  app.add_option("--jbpf_io_mem_size_mb", config.jbpf_io_mem_size_mb, "jbpf IO memory size in MBs")
      ->capture_default_str();
  app.add_option("--jbpf_ipc_mem_name", config.jbpf_ipc_mem_name, "IPC mode memory name")
      ->capture_default_str();
  app.add_option("--jbpf_ipc_mem_size", config.jbpf_ipc_mem_size, "IPC mode memory size")
      ->capture_default_str();  
  app.add_option("--jbpf_enable_lcm_ipc", config.jbpf_has_lcm_ipc_thread, "Enable LCM IPC interface")
      ->capture_default_str()->check(CLI::Range(0, 1));
  app.add_option("--jbpf_lcm_ipc_name", config.jbpf_lcm_ipc_name, "LCM IPC socket name")
      ->capture_default_str();
  app.add_option("--jbpf_run_path", config.jbpf_run_path, "jbpf run path")
      ->capture_default_str();
  app.add_option("--jbpf_namespace", config.jbpf_namespace, "jbpf namespace")
      ->capture_default_str();
  app.add_option("--jbpf_agent_cpu", config.jbpf_agent_cpu, "Agent thread CPU id")
      ->capture_default_str();
  app.add_option("--jbpf_agent_policy", config.jbpf_agent_policy, 
      "Agent thread CPU scheduling policy [0 : SCHED_OTHER, 1 : SCHED_FIFO]")
      ->capture_default_str()->check(CLI::Range(0, 1));
  app.add_option("--jbpf_agent_priority", config.jbpf_agent_priority, 
      "Agent thread CPU scheduling priority")
      ->capture_default_str()->check(CLI::Range(0, 99));
  app.add_option("--jbpf_maint_cpu", config.jbpf_maint_cpu, "Maintenance thread CPU id")
      ->capture_default_str();
  app.add_option("--jbpf_maint_policy", config.jbpf_maint_policy, 
      "Maintenance thread CPU scheduling policy [0 : SCHED_OTHER, 1 : SCHED_FIFO]")
      ->capture_default_str()->check(CLI::Range(0, 1));
  app.add_option("--jbpf_maint_priority", config.jbpf_maint_priority, 
      "Maintenance thread CPU scheduling priority")
      ->capture_default_str()->check(CLI::Range(0, 99));
}

#endif

static void configure_cli11_f1ap_args(CLI::App& app, srs_cu::cu_f1ap_appconfig& f1ap_params)
{
  add_option(app, "--bind_addr", f1ap_params.bind_addr, "F1-C bind address")->capture_default_str();
}

static void configure_cli11_nru_args(CLI::App& app, srs_cu::cu_nru_appconfig& nru_cfg)
{
  add_option(app,
             "--bind_addr",
             nru_cfg.bind_addr,
             "Default local IP address interfaces bind to, unless a specific bind address is specified")
      ->check(CLI::ValidIPV4);
  app.add_option(
      "--ext_addr", nru_cfg.ext_addr, "External IP address that is advertised to receive F1-U packets from the DU");
  add_option(app, "--udp_max_rx_msgs", nru_cfg.udp_rx_max_msgs, "Maximum amount of messages RX in a single syscall");
  add_option(app,
             "--pool_threshold",
             nru_cfg.pool_occupancy_threshold,
             "Pool occupancy threshold after which packets are dropped")
      ->check(CLI::Range(0.0, 1.0));
  ;
}

void srsran::configure_cli11_with_cu_appconfig_schema(CLI::App& app, cu_appconfig& cu_cfg)
{
  // Logging section.
  configure_cli11_with_logger_appconfig_schema(app, cu_cfg.log_cfg);

  // Buffer pool section.
  configure_cli11_with_buffer_pool_appconfig_schema(app, cu_cfg.buffer_pool_config);

  // F1AP section.
  CLI::App* cu_cp_subcmd = add_subcommand(app, "cu_cp", "CU-UP parameters")->configurable();
  CLI::App* f1ap_subcmd  = add_subcommand(*cu_cp_subcmd, "f1ap", "F1AP parameters")->configurable();
  configure_cli11_f1ap_args(*f1ap_subcmd, cu_cfg.f1ap_cfg);

  // NR-U section.
  CLI::App* cu_up_subcmd = add_subcommand(app, "cu_up", "CU-UP parameters")->configurable();
  CLI::App* nru_subcmd   = add_subcommand(*cu_up_subcmd, "nru", "NR-U parameters")->configurable();
  configure_cli11_nru_args(*nru_subcmd, cu_cfg.nru_cfg);

#ifdef JBPF_ENABLED

  // JBPF section.
  CLI::App* jbpf_subcmd = app.add_subcommand("jbpf", "JBPF configuration")->configurable();
  configure_cli11_jbpf_args(*jbpf_subcmd, cu_cfg.jbpf_cfg);

#endif
}
