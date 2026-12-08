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
import "NullUtil"
import "LogUtil"
import "GameConfiguration"
import "SmallIntegerSingletonFactory"
import "CommonStrings"
import "GameConfigurationPersistanceSingleton"
import "KeyValuePersistance"
import "BasicArrayList"
import "ABHashtable"
import "AbeClientInformationInterface"
import "StringMaker"
import "CommonSeps"

public class GameConfigurationCentral : JObject
{
public:
   LogUtil logUtil;
   GameConfiguration SCALE;
   GameConfiguration ORIENTATION;
   GameConfiguration SENSOR_UPDATE_RATE;
   GameConfiguration VIBRATION;
   GameConfiguration CHALLENGE_LEVEL;
   GameConfiguration COLLIDE_DAMAGE;
   GameConfiguration DURABILITY_CHALLENGE_LEVEL;
   GameConfiguration SPEED_CHALLENGE_LEVEL;
   GameConfiguration ATTACK_CHALLENGE_LEVEL;
   GameConfiguration CONTROL_LEVEL;
   GameConfiguration PLAYER_INPUT_WAIT;
   GameConfiguration SPEED;
   GameConfiguration SOUND_VOLUME;
   GameConfiguration MAX_GAME_OBJECTS;
   GameConfiguration MAX_LAYERS;
   int gameControlFidelity;

   void jfields_GameConfigurationCentral()
   {
    this.logUtil = LogUtil_getInstance();
    this.gameControlFidelity = 36;
   }
   GameConfigurationCentral jinit_GameConfigurationCentral_0()
   {
      jinit_JObject_0();
      jfields_GameConfigurationCentral();
      {
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        this.SCALE = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Scale"), smallIntegerSingletonFactory.getAt(2), smallIntegerSingletonFactory.getAt(2), smallIntegerSingletonFactory.getAt(3));
        this.ORIENTATION = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Orientation"), smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(8));
        this.SENSOR_UPDATE_RATE = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Sensor Update Rate"), smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(3));
        this.VIBRATION = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Vibration"), smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(3));
        this.CHALLENGE_LEVEL = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Global Challenge Level"), smallIntegerSingletonFactory.getAt(3), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.COLLIDE_DAMAGE = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Collide Damage Challenge Level"), smallIntegerSingletonFactory.getAt(3), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.DURABILITY_CHALLENGE_LEVEL = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Enemy Durability Challenge Level"), smallIntegerSingletonFactory.getAt(3), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.SPEED_CHALLENGE_LEVEL = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Enemy Speed Challenge Level"), smallIntegerSingletonFactory.getAt(3), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.ATTACK_CHALLENGE_LEVEL = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Enemy Attack Challenge Level"), smallIntegerSingletonFactory.getAt(3), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.CONTROL_LEVEL = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Control Fidelity"), smallIntegerSingletonFactory.getAt(5), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.PLAYER_INPUT_WAIT = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Input Wait"), smallIntegerSingletonFactory.getAt(5), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.SPEED = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Game Speed (Device Specific)"), smallIntegerSingletonFactory.getAt(5), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.SOUND_VOLUME = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Sound Volume"), smallIntegerSingletonFactory.getAt(6), smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(10));
        this.MAX_GAME_OBJECTS = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Max Game Objects"), smallIntegerSingletonFactory.getAt(20), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(50));
        this.MAX_LAYERS = (GameConfiguration { }).jinit_GameConfiguration_4(JR_lit("Max Layers"), smallIntegerSingletonFactory.getAt(20), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(50));
      }
      return this;
   }
   virtual void load(JObject abeClientInformation)
   {
      Integer jtemp3;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            SmallIntegerSingletonFactory smallIntegerSingletonFactory;
            KeyValuePersistance keyValuePersistance;
            BasicArrayList list;
            smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
            keyValuePersistance = GameConfigurationPersistanceSingleton_getInstance();
            keyValuePersistance.clear();
            keyValuePersistance.loadAll(abeClientInformation);
            list = keyValuePersistance.getIds();
            if (list.size() > 0) {
                ABHashtable hashtable;
                JObject anyType;
                JString value;
                hashtable = keyValuePersistance.get_(0);
                anyType = ((JObject)(this.SCALE.getName()));
                value = ((JString)(hashtable.get_(anyType)));
                jtemp3 = Integer_valueOfString(value);
                this.SCALE.setValue(smallIntegerSingletonFactory.getAt(jtemp3.intValue()));
            } else {
                this.logUtil.putF(JR_lit("No Game Configuration To Load"), this, commonStrings.LOAD);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.LOAD, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void setGameControlFidelity(int gameControlFidelity)
   {
        this.gameControlFidelity = gameControlFidelity;
   }
   virtual int getGameControlFidelity()
   {
        return this.gameControlFidelity;
   }
   virtual JString toString()
   {
      Integer jtemp4;
      Integer jtemp5;
      Integer jtemp6;
      Integer jtemp7;
      Integer jtemp8;
      Integer jtemp9;
      Integer jtemp10;
      Integer jtemp11;
      Integer jtemp12;
      Integer jtemp13;
      Integer jtemp14;
      Integer jtemp15;
      Integer jtemp16;
        StringMaker stringBuffer;
        CommonSeps commonStrings;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        commonStrings = CommonSeps_getInstance();
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.SCALE.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp4 = this.SCALE.getValue();
        stringBuffer.appendint(((int) jtemp4.intValue()));
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.ORIENTATION.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp5 = this.ORIENTATION.getValue();
        stringBuffer.appendint(((int) jtemp5.intValue()));
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.SENSOR_UPDATE_RATE.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp6 = this.SENSOR_UPDATE_RATE.getValue();
        stringBuffer.appendint(((int) jtemp6.intValue()));
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.VIBRATION.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp7 = this.VIBRATION.getValue();
        stringBuffer.appendint(((int) jtemp7.intValue()));
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.CHALLENGE_LEVEL.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp8 = this.CHALLENGE_LEVEL.getValue();
        stringBuffer.appendint(((int) jtemp8.intValue()));
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.COLLIDE_DAMAGE.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp9 = this.COLLIDE_DAMAGE.getValue();
        stringBuffer.appendint(((int) jtemp9.intValue()));
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.DURABILITY_CHALLENGE_LEVEL.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp10 = this.DURABILITY_CHALLENGE_LEVEL.getValue();
        stringBuffer.appendint(((int) jtemp10.intValue()));
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.SPEED_CHALLENGE_LEVEL.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp11 = this.SPEED_CHALLENGE_LEVEL.getValue();
        stringBuffer.appendint(((int) jtemp11.intValue()));
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.ATTACK_CHALLENGE_LEVEL.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp12 = this.ATTACK_CHALLENGE_LEVEL.getValue();
        stringBuffer.appendint(((int) jtemp12.intValue()));
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.CONTROL_LEVEL.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp13 = this.CONTROL_LEVEL.getValue();
        stringBuffer.appendint(((int) jtemp13.intValue()));
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.SPEED.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp14 = this.SPEED.getValue();
        stringBuffer.appendint(((int) jtemp14.intValue()));
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.MAX_GAME_OBJECTS.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp15 = this.MAX_GAME_OBJECTS.getValue();
        stringBuffer.appendint(((int) jtemp15.intValue()));
        stringBuffer.append(commonStrings.COMMA_SEP);
        stringBuffer.append(this.MAX_LAYERS.getName());
        stringBuffer.append(commonStrings.EQUALS);
        jtemp16 = this.MAX_LAYERS.getValue();
        stringBuffer.appendint(((int) jtemp16.intValue()));
        return stringBuffer.toString();
   }
};

JObject GameConfigurationCentral_SINGLETON;

void GameConfigurationCentral_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   GameConfigurationCentral_SINGLETON = jtemp1.NULL_OBJECT;
}

GameConfigurationCentral GameConfigurationCentral_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((GameConfigurationCentral_jclinit(), GameConfigurationCentral_SINGLETON) == jtemp2.NULL_OBJECT) {
            GameConfigurationCentral_SINGLETON = (GameConfigurationCentral { }).jinit_GameConfigurationCentral_0();
        }
        return ((GameConfigurationCentral)((GameConfigurationCentral_jclinit(), GameConfigurationCentral_SINGLETON)));
}


