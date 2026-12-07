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
// package org.allbinary.game.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "SmallIntegerSingletonFactory"
import "BooleanFactory"
import "GameConfigurationSingleton"
import "GameFeatureEventHandler"
import "GameFeatureEvent"
import "StringMaker"

public class GameConfiguration : JObject
{
public:
   JString name;
   Integer defaultValue;
   Integer value;
   Integer minValue;
   Integer maxValue;
   Boolean modifiable;

   void jfields_GameConfiguration()
   {
      StringUtil jtemp1;
      SmallIntegerSingletonFactory jtemp2;
      BooleanFactory jtemp3;
    jtemp1 = StringUtil_getInstance();
    this.name = jtemp1.EMPTY_STRING;
    jtemp2 = SmallIntegerSingletonFactory_getInstance();
    this.defaultValue = jtemp2.getAt(0);
    this.value = (GameConfiguration_jclinit(), GameConfiguration_MIN_VALUE);
    this.minValue = this.defaultValue;
    this.maxValue = this.defaultValue;
    jtemp3 = BooleanFactory_getInstance();
    this.modifiable = jtemp3.TRUE;
   }
   GameConfiguration jinit_GameConfiguration_4(JString name, Integer defaultValue, Integer minValue, Integer maxValue)
   {
      ABHashtable jtemp4;
      GameConfigurationSingleton jtemp5;
      jinit_JObject_0();
      jfields_GameConfiguration();
      {
        this.setName(name);
        this.setDefaultValue(defaultValue);
        this.value = this.getDefaultValue();
        this.setMinValue(minValue);
        this.setMaxValue(maxValue);
        jtemp5 = GameConfigurationSingleton_getInstance();
        jtemp4 = jtemp5.getHashtable();
        jtemp4.put(this.getName(), this);
      }
      return this;
   }
   virtual void setValue(Integer value)
   {
      GameFeatureEventHandler jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
        if (this.value != value) {
            Integer oldValue;
            oldValue = this.value;
            this.value = value;
            jtemp12 = (StringMaker { }).jinit_StringMaker_0();
            jtemp11 = jtemp12.append(this.name);
            jtemp10 = jtemp11.append(JR_lit(" value: from: "));
            jtemp9 = jtemp10.appendint(((int) oldValue.intValue()));
            jtemp8 = jtemp9.append(JR_lit(" to "));
            jtemp7 = jtemp8.appendint(((int) this.value.intValue()));
            jtemp6 = GameFeatureEventHandler_getInstance();
            jtemp6.fireEvent((GameFeatureEvent { }).jinit_GameFeatureEvent_2(this, jtemp7.toString()));
        }
   }
   virtual Integer getValue()
   {
        return this.value;
   }
   virtual void setMaxValue(Integer maxValue)
   {
        this.maxValue = maxValue;
   }
   virtual Integer getMaxValue()
   {
        return this.maxValue;
   }
   virtual void setMinValue(Integer minValue)
   {
        this.minValue = minValue;
   }
   virtual Integer getMinValue()
   {
        return this.minValue;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setDefaultValue(Integer defaultValue)
   {
        this.defaultValue = defaultValue;
   }
   virtual Integer getDefaultValue()
   {
        return this.defaultValue;
   }
   virtual void setDefault()
   {
        this.setValue(this.getDefaultValue());
   }
   virtual JString toString()
   {
      Integer jtemp13;
      Integer jtemp14;
      Integer jtemp15;
      Integer jtemp16;
      Boolean jtemp17;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Name: "));
        stringBuffer.append(this.name);
        stringBuffer.append(JR_lit(" Min: "));
        jtemp13 = this.getMinValue();
        stringBuffer.appendint(((int) jtemp13.intValue()));
        stringBuffer.append(JR_lit(" Max: "));
        jtemp14 = this.getMaxValue();
        stringBuffer.appendint(((int) jtemp14.intValue()));
        stringBuffer.append(JR_lit(" Value: "));
        jtemp15 = this.getValue();
        stringBuffer.appendint(((int) jtemp15.intValue()));
        stringBuffer.append(JR_lit(" Default: "));
        jtemp16 = this.getDefaultValue();
        stringBuffer.appendint(((int) jtemp16.intValue()));
        stringBuffer.append(JR_lit(" Modifiable: "));
        jtemp17 = this.isModifiable();
        stringBuffer.appendboolean(jtemp17.booleanValue());
        return stringBuffer.toString();
   }
   virtual void setModifiable(Boolean modifiable)
   {
        this.modifiable = modifiable;
   }
   virtual Boolean isModifiable()
   {
        return this.modifiable;
   }
};

Integer GameConfiguration_MIN_VALUE;

void GameConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameConfiguration_MIN_VALUE = (Integer { }).jinit_Integer_1(Integer_MIN_VALUE);
}


