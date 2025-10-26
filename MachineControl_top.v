
module MachineControl_top

(
	input [2:0] MOT_ERR,    // 1 - активный логич уровень, если 1 - значит сбой работы мотора
	input [2:0] FAIL_SENSn, // 0 - активный уровень, если 0 - значит сработал датчик аварии
	output [2:0] MOT_ENA,
	output       LED_GREEN_OK,
	output       LED_RED_ERR
);

assign LED_GREEN_OK = !MOT_ERR[2]&!MOT_ERR[1]&!MOT_ERR[0]&
                       FAIL_SENSn[2] & FAIL_SENSn [1]&FAIL_SENSn[0];

assign LED_RED_ERR = !LED_GREEN_OK;

assign MOT_ENA = LED_GREEN_OK? 3'b111 : 3'b000; 

endmodule