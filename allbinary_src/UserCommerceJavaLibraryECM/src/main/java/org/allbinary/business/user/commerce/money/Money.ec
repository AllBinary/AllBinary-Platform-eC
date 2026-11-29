/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringValidationUtil"
import "StringMaker"
import "AbPathData"
import "CommonPhoneStrings"
import "StringUtil"

public class Money : JObject
{
public:
   Long units;
   JString DEFAULT_CURRENCY;

   void jfields_Money()
   {
    this.DEFAULT_CURRENCY = JR_lit("USD");
   }
   Money jinit_Money_1_Money(Money money)
   {
      jinit_JObject_0();
      jfields_Money();
      {
        this.units = (Long { }).jinit_Long_1(money.getUnits());
      }
      return this;
   }
   Money jinit_Money_0()
   {
      jinit_JObject_0();
      jfields_Money();
      {
        this.units = (Long { }).jinit_Long_1(0);
      }
      return this;
   }
   Money jinit_Money_1_String(JString usDollarStr)
   {
      StringValidationUtil jtemp1;
      jinit_JObject_0();
      jfields_Money();
      {
        jtemp1 = StringValidationUtil_getInstance();
        if (usDollarStr != null && jtemp1.isNumber(usDollarStr)) {
            this.units = (Long { }).jinit_Long_1(this.convertUsdToUnits(usDollarStr));
        }
      }
      return this;
   }
   Money jinit_Money_1_long(int64 units)
   {
      jinit_JObject_0();
      jfields_Money();
      {
        this.units = (Long { }).jinit_Long_1(units);
      }
      return this;
   }
   virtual bool isValid()
   {
        if (this.units != null && this.units.longValue() > 0LL && this.units.longValue() < (Long_jclinit(), Long_MAX_VALUE)) {
            return true;
        } else {
            return false;
        }
   }
   virtual void add_1_Money(Money moreMoney)
   {
        this.add_1_String(moreMoney.toString());
   }
   virtual void add_1_String(JString usDollarStr)
   {
        this.units = (Long { }).jinit_Long_1(this.units.longValue() + this.convertUsdToUnits(usDollarStr));
   }
   virtual void subtract(JString usDollarStr)
   {
        this.units = (Long { }).jinit_Long_1(this.units.longValue() - this.convertUsdToUnits(usDollarStr));
   }
   virtual void multiply_1_Float(Float multiplier)
   {
      Float jtemp2;
        jtemp2 = (Float { }).jinit_Float_1_float(((float) this.units.longValue()) * multiplier.floatValue());
        this.units = (Long { }).jinit_Long_1(jtemp2.longValue());
   }
   virtual void multiply_1_int(int multiplier)
   {
        this.units = (Long { }).jinit_Long_1(this.units.longValue() * ((int64) multiplier));
   }
   JString convertUnitsTo(JString currency)
   {
      Long jtemp3;
      AbPathData jtemp4;
      CommonPhoneStrings jtemp5;
      Long jtemp6;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        if (currency.compareTo(this.DEFAULT_CURRENCY) == 0) {
            int64 dollar;
            int64 cents;
            dollar = this.units.longValue() / 100LL;
            cents = this.units.longValue() - (dollar * 100LL);
            jtemp3 = (Long { }).jinit_Long_1(dollar);
            stringBuffer.append(jtemp3.toString());
            jtemp4 = AbPathData_getInstance();
            stringBuffer.append(jtemp4.EXTENSION_SEP);
            if (cents < 10LL) {
                jtemp5 = CommonPhoneStrings_getInstance();
                stringBuffer.append(jtemp5.ZERO);
            }
            jtemp6 = (Long { }).jinit_Long_1(cents);
            stringBuffer.append(jtemp6.toString());
        }
        return stringBuffer.toString();
   }
   int64 convertUsdToUnits(JString usDollarStr)
   {
      AbPathData jtemp7;
      Long jtemp8;
      Long jtemp9;
      Long jtemp10;
        int64 localUnit;
        int index;
        StringUtil stringUtil;
        JString dollarStr;
        JString centsStr;
        localUnit = 0LL;
        jtemp7 = AbPathData_getInstance();
        index = usDollarStr.indexOf_1(jtemp7.EXTENSION_SEP);
        stringUtil = StringUtil_getInstance();
        dollarStr = stringUtil.EMPTY_STRING;
        centsStr = stringUtil.EMPTY_STRING;
        if (index < 1) {
            dollarStr = JString_copy(usDollarStr);
            centsStr = JR_lit("00");
        } else {
            dollarStr = JString_copy(usDollarStr.substring_2(0, index));
            centsStr = JString_copy(usDollarStr.substring_1(index + 1));
        }
        jtemp9 = (Long { }).jinit_Long_1(dollarStr);
        jtemp8 = (Long { }).jinit_Long_1(jtemp9.longValue() * 100LL);
        localUnit = jtemp8.longValue();
        jtemp10 = (Long { }).jinit_Long_1(centsStr);
        localUnit += jtemp10.longValue();
        return localUnit;
   }
   virtual int64 getUnits()
   {
        return this.units.longValue();
   }
   virtual Long getUnitsLong()
   {
        return this.units;
   }
   virtual JString toString()
   {
        return JString_copy(this.convertUnitsTo(this.DEFAULT_CURRENCY));
   }
};


void Money_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


