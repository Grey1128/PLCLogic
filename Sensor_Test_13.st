PROGRAM program0
  VAR
    HighSensor AT %IX100.0 : BOOL;
    LowSensor AT %IX100.1 : BOOL;
    Start AT %IX100.2 : BOOL;
    Discharge AT %IX100.3 : BOOL;
  END_VAR
  VAR
    AutoFilling : BOOL;
    AutoDischarging : BOOL;
    ManualFilling : BOOL;
    ManualDischarging : BOOL;
  END_VAR
  VAR
    FillValve AT %QX100.0 : BOOL;
    DischargeValve AT %QX100.1 : BOOL;
    LightIndicator AT %QX100.2 : BOOL;
  END_VAR
  VAR
    InitialFilling : BOOL;
    InitialFillComplete : BOOL;
    SystemInitial : BOOL;
    AllowManualOps : BOOL;
    Filling : BOOL;
    Discharging : BOOL;
    TimeFilling : TIME;
    TimeDischarging : TIME;
    RS0 : RS;
    RS1 : RS;
    TON0 : TON;
    RS2 : RS;
    RS3 : RS;
    TON1 : TON;
    RS4 : RS;
    TON2 : TON;
    RS5 : RS;
    TON3 : TON;
    _TMP_NOT126_OUT : BOOL;
    _TMP_NOT127_OUT : BOOL;
    _TMP_AND128_OUT : BOOL;
    _TMP_NOT131_OUT : BOOL;
    _TMP_AND129_OUT : BOOL;
    _TMP_NOT156_OUT : BOOL;
    _TMP_AND158_OUT : BOOL;
    _TMP_AND160_OUT : BOOL;
    _TMP_OR165_OUT : BOOL;
    _TMP_OR203_OUT : BOOL;
    _TMP_OR204_OUT : BOOL;
    _TMP_AND180_OUT : BOOL;
    _TMP_NOT193_OUT : BOOL;
    _TMP_AND181_OUT : BOOL;
    _TMP_OR185_OUT : BOOL;
    _TMP_AND194_OUT : BOOL;
    _TMP_AND195_OUT : BOOL;
    _TMP_NOT202_OUT : BOOL;
    _TMP_OR199_OUT : BOOL;
    _TMP_OR207_OUT : BOOL;
    _TMP_NOT210_OUT : BOOL;
    _TMP_AND211_OUT : BOOL;
    _TMP_AND143_OUT : BOOL;
    _TMP_NOT145_OUT : BOOL;
    _TMP_AND144_OUT : BOOL;
    _TMP_NOT152_OUT : BOOL;
    _TMP_OR150_OUT : BOOL;
    _TMP_NOT170_OUT : BOOL;
    _TMP_NOT171_OUT : BOOL;
    _TMP_AND174_OUT : BOOL;
    _TMP_AND173_OUT : BOOL;
  END_VAR

  _TMP_NOT126_OUT := NOT(LowSensor);
  _TMP_NOT127_OUT := NOT(HighSensor);
  _TMP_AND128_OUT := AND(_TMP_NOT126_OUT, _TMP_NOT127_OUT);
  _TMP_NOT131_OUT := NOT(SystemInitial);
  _TMP_AND129_OUT := AND(_TMP_AND128_OUT, _TMP_NOT131_OUT);
  RS0(S := _TMP_AND129_OUT, R1 := HighSensor);
  InitialFilling := RS0.Q1;
  _TMP_NOT156_OUT := NOT(LowSensor);
  _TMP_AND158_OUT := AND(_TMP_NOT156_OUT, ManualDischarging);
  _TMP_AND160_OUT := AND(_TMP_AND158_OUT, SystemInitial);
  TON1(IN := RS3.Q1, PT := T#3s);
  _TMP_OR165_OUT := OR(TON1.Q, HighSensor);
  RS3(S := _TMP_AND160_OUT, R1 := _TMP_OR165_OUT);
  AutoFilling := RS3.Q1;
  FillValve := Filling;
  _TMP_OR203_OUT := OR(InitialFilling, AutoFilling);
  _TMP_OR204_OUT := OR(_TMP_OR203_OUT, ManualFilling);
  Filling := _TMP_OR204_OUT;
  _TMP_AND180_OUT := AND(Start, AllowManualOps);
  _TMP_NOT193_OUT := NOT(HighSensor);
  _TMP_AND181_OUT := AND(_TMP_AND180_OUT, _TMP_NOT193_OUT);
  TON2(IN := RS4.Q1, PT := T#5s);
  _TMP_OR185_OUT := OR(TON2.Q, HighSensor);
  RS4(S := _TMP_AND181_OUT, R1 := _TMP_OR185_OUT);
  ManualFilling := RS4.Q1;
  _TMP_AND194_OUT := AND(Discharge, AllowManualOps);
  _TMP_AND195_OUT := AND(_TMP_AND194_OUT, LowSensor);
  TON3(IN := RS5.Q1, PT := T#5s);
  _TMP_NOT202_OUT := NOT(LowSensor);
  _TMP_OR199_OUT := OR(TON3.Q, _TMP_NOT202_OUT);
  RS5(S := _TMP_AND195_OUT, R1 := _TMP_OR199_OUT);
  ManualDischarging := RS5.Q1;
  _TMP_OR207_OUT := OR(ManualDischarging, AutoDischarging);
  Discharging := _TMP_OR207_OUT;
  DischargeValve := Discharging;
  RS1(S := HighSensor, R1 := FALSE);
  SystemInitial := RS1.Q1;
  _TMP_NOT210_OUT := NOT(RS0.Q1);
  _TMP_AND211_OUT := AND(SystemInitial, _TMP_NOT210_OUT);
  InitialFillComplete := _TMP_AND211_OUT;
  _TMP_AND143_OUT := AND(HighSensor, SystemInitial);
  _TMP_NOT145_OUT := NOT(InitialFilling);
  _TMP_AND144_OUT := AND(_TMP_AND143_OUT, _TMP_NOT145_OUT);
  TON0(IN := RS2.Q1, PT := T#3s);
  _TMP_NOT152_OUT := NOT(LowSensor);
  _TMP_OR150_OUT := OR(TON0.Q, _TMP_NOT152_OUT);
  RS2(S := _TMP_AND144_OUT, R1 := _TMP_OR150_OUT);
  AutoDischarging := RS2.Q1;
  _TMP_NOT170_OUT := NOT(AutoFilling);
  _TMP_NOT171_OUT := NOT(AutoDischarging);
  _TMP_AND174_OUT := AND(_TMP_NOT170_OUT, _TMP_NOT171_OUT);
  _TMP_AND173_OUT := AND(InitialFillComplete, _TMP_AND174_OUT);
  AllowManualOps := _TMP_AND173_OUT;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms,PRIORITY := 0);
    PROGRAM instance0 WITH task0 : program0;
  END_RESOURCE
END_CONFIGURATION

(*DBG:char md5[] = "586e7386c8e2df0285e6b621809c5d8e";*)
(*DBG:/**)
(*DBG: * This file is part of OpenPLC Runtime*)
(*DBG: **)
(*DBG: * Copyright (C) 2023 Autonomy, GP Orcullo*)
(*DBG: * Based on the work by GP Orcullo on Beremiz for uC*)
(*DBG: **)
(*DBG: * This program is free software; you can redistribute it and/or*)
(*DBG: * modify it under the terms of the GNU General Public License*)
(*DBG: * as published by the Free Software Foundation; either version 2*)
(*DBG: * of the License, or (at your option) any later version.*)
(*DBG: **)
(*DBG: * This program is distributed in the hope that it will be useful,*)
(*DBG: * but WITHOUT ANY WARRANTY; without even the implied warranty of*)
(*DBG: * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the*)
(*DBG: * GNU General Public License for more details.*)
(*DBG: **)
(*DBG: * You should have received a copy of the GNU General Public License*)
(*DBG: * along with this program; If not, see <http://www.gnu.org/licenses/>.*)
(*DBG: **)
(*DBG: */*)
(*DBG:*)
(*DBG:#include <stdbool.h>*)
(*DBG:*)
(*DBG:#include "iec_types_all.h"*)
(*DBG:#include "POUS.h"*)
(*DBG:*)
(*DBG:#define SAME_ENDIANNESS      0*)
(*DBG:#define REVERSE_ENDIANNESS   1*)
(*DBG:*)
(*DBG:uint8_t endianness;*)
(*DBG:*)
(*DBG:*)
(*DBG:extern PROGRAM0 RES0__INSTANCE0;*)
(*DBG:*)
(*DBG:static const struct {*)
(*DBG:    void *ptr;*)
(*DBG:    __IEC_types_enum type;*)
(*DBG:} debug_vars[] = {*)
(*DBG:    {&(RES0__INSTANCE0.HIGHSENSOR), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.LOWSENSOR), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.START), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.DISCHARGE), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.AUTOFILLING), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.AUTODISCHARGING), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.MANUALFILLING), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.MANUALDISCHARGING), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.FILLVALVE), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.DISCHARGEVALVE), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.LIGHTINDICATOR), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.INITIALFILLING), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.INITIALFILLCOMPLETE), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.SYSTEMINITIAL), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.ALLOWMANUALOPS), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.FILLING), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.DISCHARGING), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TIMEFILLING), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TIMEDISCHARGING), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS0.EN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS0.ENO), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS0.S), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS0.R1), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS0.Q1), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS1.EN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS1.ENO), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS1.S), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS1.R1), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS1.Q1), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON0.EN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON0.ENO), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON0.IN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON0.PT), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON0.Q), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON0.ET), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON0.STATE), SINT_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON0.PREV_IN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON0.CURRENT_TIME), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON0.START_TIME), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS2.EN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS2.ENO), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS2.S), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS2.R1), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS2.Q1), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS3.EN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS3.ENO), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS3.S), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS3.R1), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS3.Q1), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON1.EN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON1.ENO), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON1.IN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON1.PT), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON1.Q), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON1.ET), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON1.STATE), SINT_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON1.PREV_IN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON1.CURRENT_TIME), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON1.START_TIME), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS4.EN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS4.ENO), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS4.S), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS4.R1), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS4.Q1), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON2.EN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON2.ENO), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON2.IN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON2.PT), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON2.Q), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON2.ET), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON2.STATE), SINT_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON2.PREV_IN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON2.CURRENT_TIME), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON2.START_TIME), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS5.EN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS5.ENO), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS5.S), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS5.R1), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.RS5.Q1), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON3.EN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON3.ENO), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON3.IN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON3.PT), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON3.Q), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON3.ET), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON3.STATE), SINT_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON3.PREV_IN), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON3.CURRENT_TIME), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0.TON3.START_TIME), TIME_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_NOT126_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_NOT127_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND128_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_NOT131_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND129_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_NOT156_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND158_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND160_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_OR165_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_OR203_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_OR204_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND180_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_NOT193_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND181_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_OR185_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND194_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND195_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_NOT202_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_OR199_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_OR207_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_NOT210_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND211_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND143_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_NOT145_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND144_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_NOT152_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_OR150_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_NOT170_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_NOT171_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND174_OUT), BOOL_ENUM},*)
(*DBG:    {&(RES0__INSTANCE0._TMP_AND173_OUT), BOOL_ENUM},*)
(*DBG:};*)
(*DBG:*)
(*DBG:#define VAR_COUNT               120*)
(*DBG:*)
(*DBG:uint16_t get_var_count(void)*)
(*DBG:{*)
(*DBG:    return VAR_COUNT;*)
(*DBG:}*)
(*DBG:*)
(*DBG:size_t get_var_size(size_t idx)*)
(*DBG:{*)
(*DBG:    if (idx >= VAR_COUNT)*)
(*DBG:    {*)
(*DBG:        return 0;*)
(*DBG:    }*)
(*DBG:    switch (debug_vars[idx].type) {*)
(*DBG:    case SINT_ENUM:*)
(*DBG:        return sizeof(SINT);*)
(*DBG:    case BOOL_ENUM:*)
(*DBG:        return sizeof(BOOL);*)
(*DBG:    case TIME_ENUM:*)
(*DBG:        return sizeof(TIME);*)
(*DBG:    default:*)
(*DBG:        return 0;*)
(*DBG:    }*)
(*DBG:}*)
(*DBG:*)
(*DBG:void *get_var_addr(size_t idx)*)
(*DBG:{*)
(*DBG:    void *ptr = debug_vars[idx].ptr;*)
(*DBG:*)
(*DBG:    switch (debug_vars[idx].type) {*)
(*DBG:    case SINT_ENUM:*)
(*DBG:        return (void *)&((__IEC_SINT_t *) ptr)->value;*)
(*DBG:    case BOOL_ENUM:*)
(*DBG:        return (void *)&((__IEC_BOOL_t *) ptr)->value;*)
(*DBG:    case TIME_ENUM:*)
(*DBG:        return (void *)&((__IEC_TIME_t *) ptr)->value;*)
(*DBG:    default:*)
(*DBG:        return 0;*)
(*DBG:    }*)
(*DBG:}*)
(*DBG:*)
(*DBG:void force_var(size_t idx, bool forced, void *val)*)
(*DBG:{*)
(*DBG:    void *ptr = debug_vars[idx].ptr;*)
(*DBG:*)
(*DBG:    if (forced) {*)
(*DBG:        size_t var_size = get_var_size(idx);*)
(*DBG:        switch (debug_vars[idx].type) {*)
(*DBG:        case SINT_ENUM: {*)
(*DBG:            memcpy(&((__IEC_SINT_t *) ptr)->value, val, var_size);*)
(*DBG:            //((__IEC_SINT_t *) ptr)->value = *((SINT *) val);*)
(*DBG:            ((__IEC_SINT_t *) ptr)->flags |= __IEC_FORCE_FLAG;*)
(*DBG:            break;*)
(*DBG:        }*)
(*DBG:        case BOOL_ENUM: {*)
(*DBG:            memcpy(&((__IEC_BOOL_t *) ptr)->value, val, var_size);*)
(*DBG:            //((__IEC_BOOL_t *) ptr)->value = *((BOOL *) val);*)
(*DBG:            ((__IEC_BOOL_t *) ptr)->flags |= __IEC_FORCE_FLAG;*)
(*DBG:            break;*)
(*DBG:        }*)
(*DBG:        case TIME_ENUM: {*)
(*DBG:            memcpy(&((__IEC_TIME_t *) ptr)->value, val, var_size);*)
(*DBG:            //((__IEC_TIME_t *) ptr)->value = *((TIME *) val);*)
(*DBG:            ((__IEC_TIME_t *) ptr)->flags |= __IEC_FORCE_FLAG;*)
(*DBG:            break;*)
(*DBG:        }*)
(*DBG:        default:*)
(*DBG:            break;*)
(*DBG:        }*)
(*DBG:    } else {*)
(*DBG:        switch (debug_vars[idx].type) {*)
(*DBG:        case SINT_ENUM:*)
(*DBG:            ((__IEC_SINT_t *) ptr)->flags &= ~__IEC_FORCE_FLAG;*)
(*DBG:            break;*)
(*DBG:        case BOOL_ENUM:*)
(*DBG:            ((__IEC_BOOL_t *) ptr)->flags &= ~__IEC_FORCE_FLAG;*)
(*DBG:            break;*)
(*DBG:        case TIME_ENUM:*)
(*DBG:            ((__IEC_TIME_t *) ptr)->flags &= ~__IEC_FORCE_FLAG;*)
(*DBG:            break;*)
(*DBG:        default:*)
(*DBG:            break;*)
(*DBG:        }*)
(*DBG:    }*)
(*DBG:}*)
(*DBG:*)
(*DBG:void swap_bytes(void *ptr, size_t size) *)
(*DBG:{*)
(*DBG:    uint8_t *bytePtr = (uint8_t *)ptr;*)
(*DBG:    size_t i;*)
(*DBG:    for (i = 0; i < size / 2; ++i) *)
(*DBG:    {*)
(*DBG:        uint8_t temp = bytePtr[i];*)
(*DBG:        bytePtr[i] = bytePtr[size - 1 - i];*)
(*DBG:        bytePtr[size - 1 - i] = temp;*)
(*DBG:    }*)
(*DBG:}*)
(*DBG:*)
(*DBG:void trace_reset(void)*)
(*DBG:{*)
(*DBG:    for (size_t i=0; i < VAR_COUNT; i++) *)
(*DBG:    {*)
(*DBG:        force_var(i, false, 0);*)
(*DBG:    }*)
(*DBG:}*)
(*DBG:*)
(*DBG:void set_trace(size_t idx, bool forced, void *val)*)
(*DBG:{*)
(*DBG:    if (idx >= 0 && idx < VAR_COUNT) *)
(*DBG:    {*)
(*DBG:        if (endianness == REVERSE_ENDIANNESS)*)
(*DBG:        {*)
(*DBG:            // Aaaaarghhhh... Stupid AVR is Big Endian.*)
(*DBG:            swap_bytes(val, get_var_size(idx));*)
(*DBG:        }*)
(*DBG:*)
(*DBG:        force_var(idx, forced, val);*)
(*DBG:    }*)
(*DBG:}*)
(*DBG:*)
(*DBG:void set_endianness(uint8_t value)*)
(*DBG:{*)
(*DBG:    if (value == SAME_ENDIANNESS || value == REVERSE_ENDIANNESS)*)
(*DBG:    {*)
(*DBG:        endianness = value;*)
(*DBG:    }*)
(*DBG:}*)
(*DBG:*)