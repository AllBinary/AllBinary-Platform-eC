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
import "LogUtil"
import "CommonStrings"
import "GameConfigurationSingleton"
import "GameConfiguration"
import "GameOptionsForm"
import "GameConfigurationGauge"
import "SmallIntegerSingletonFactory"
import "StringMaker"
import "GameConfigurationCentral"
import "LcduiItem"

public class GameConfigurationUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString GAUGE_UPDATE;
   JString FROM;
   JString TO;
   int COMPETITION_VALUE;

   void jfields_GameConfigurationUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.GAUGE_UPDATE = JR_lit("Gauge Update: ");
    this.FROM = JR_lit(" from: ");
    this.TO = JR_lit(" to: ");
    this.COMPETITION_VALUE = 1;
   }

   GameConfigurationUtil jinit_GameConfigurationUtil_0()
   {
      jinit_JObject_0();
      jfields_GameConfigurationUtil();
      return this;
   }
   virtual void change(GameOptionsForm gameOptionsForm, GameConfigurationGauge gauge)
   {
        GameConfigurationSingleton gameConfigurationSingleton;
        GameConfiguration gameConfiguration;
        this.update(gauge);
        gameConfigurationSingleton = GameConfigurationSingleton_getInstance();
        gameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel_0());
        this.updateChallange(gameOptionsForm, gameConfiguration);
   }
   virtual void update(GameConfigurationGauge gauge)
   {
      Integer jtemp1;
      Integer jtemp2;
        GameConfigurationSingleton gameConfigurationSingleton;
        GameConfiguration gameConfiguration;
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        Integer value;
        StringMaker stringBuffer;
        gameConfigurationSingleton = GameConfigurationSingleton_getInstance();
        gameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel_0());
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        jtemp1 = gameConfiguration.getMinValue();
        value = smallIntegerSingletonFactory.getAt(gauge.getValue_0() + jtemp1.intValue());
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.GAUGE_UPDATE);
        stringBuffer.append(gameConfiguration.getName());
        stringBuffer.append(this.FROM);
        jtemp2 = gameConfiguration.getValue();
        stringBuffer.appendint(((int) jtemp2.intValue()));
        stringBuffer.append(this.TO);
        stringBuffer.appendint(((int) value.intValue()));
        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.UPDATE);
        gameConfiguration.setValue(value);
   }
   virtual void setDefault(GameConfigurationGauge gauge)
   {
      Integer jtemp3;
      Integer jtemp4;
      Integer jtemp5;
        GameConfigurationSingleton gameConfigurationSingleton;
        GameConfiguration gameConfiguration;
        StringMaker stringBuffer;
        gameConfigurationSingleton = GameConfigurationSingleton_getInstance();
        gameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel_0());
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Gauge Default: "));
        stringBuffer.append(gameConfiguration.getName());
        stringBuffer.append(this.TO);
        jtemp3 = gameConfiguration.getDefaultValue();
        stringBuffer.appendint(((int) jtemp3.intValue()));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("setDefault"));
        jtemp4 = gameConfiguration.getDefaultValue();
        jtemp5 = gameConfiguration.getMinValue();
        gauge.setValue_1_int(jtemp4.intValue() - jtemp5.intValue());
        gameConfiguration.setValue(gameConfiguration.getDefaultValue());
   }
   virtual void updateChallange(GameOptionsForm gameOptionsForm, GameConfiguration gameConfiguration)
   {
      Integer jtemp6;
      Integer jtemp7;
      Integer jtemp8;
      Integer jtemp9;
      Integer jtemp10;
      Integer jtemp11;
      Integer jtemp12;
      Integer jtemp13;
        GameConfigurationSingleton gameConfigurationSingleton;
        GameConfigurationCentral gameConfigurationCentral;
        gameConfigurationSingleton = GameConfigurationSingleton_getInstance();
        gameConfigurationCentral = GameConfigurationCentral_getInstance();
        if (gameConfiguration == gameConfigurationCentral.CHALLENGE_LEVEL) {
            int size;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("updateChallange"));
            gameConfigurationCentral.COLLIDE_DAMAGE.setValue(gameConfiguration.getValue());
            gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.setValue(gameConfiguration.getValue());
            gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.setValue(gameConfiguration.getValue());
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setValue(gameConfiguration.getValue());
            size = gameOptionsForm.size_0();
            { int index; for (index = 0; index < size; index++) {
                LcduiItem item;
                item = gameOptionsForm.get__1_int(index);
                if (JR_isA(item, class(GameConfigurationGauge))) {
                    GameConfigurationGauge gauge;
                    JString name;
                    GameConfiguration nextGameConfiguration;
                    gauge = ((GameConfigurationGauge)(item));
                    name = item.getLabel_0();
                    nextGameConfiguration = gameConfigurationSingleton.getInstanceByName(name);
                    if (nextGameConfiguration == gameConfigurationCentral.COLLIDE_DAMAGE) {
                        jtemp12 = gameConfigurationCentral.COLLIDE_DAMAGE.getValue();
                        jtemp13 = gameConfiguration.getMinValue();
                        gauge.setValue_1_int(jtemp12.intValue() - jtemp13.intValue());
                    } else if (nextGameConfiguration == gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL) {
                        jtemp10 = gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue();
                        jtemp11 = gameConfiguration.getMinValue();
                        gauge.setValue_1_int(jtemp10.intValue() - jtemp11.intValue());
                    } else if (nextGameConfiguration == gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL) {
                        jtemp8 = gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue();
                        jtemp9 = gameConfiguration.getMinValue();
                        gauge.setValue_1_int(jtemp8.intValue() - jtemp9.intValue());
                    } else if (nextGameConfiguration == gameConfigurationCentral.SPEED_CHALLENGE_LEVEL) {
                        jtemp6 = gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue();
                        jtemp7 = gameConfiguration.getMinValue();
                        gauge.setValue_1_int(jtemp6.intValue() - jtemp7.intValue());
                    }
                }
            } }
        }
   }
   virtual void updateCompetitionValue()
   {
      Integer jtemp14;
      Integer jtemp15;
      Integer jtemp16;
      Integer jtemp17;
        GameConfigurationCentral gameConfigurationCentral;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("updateCompetitionValue"));
        gameConfigurationCentral = GameConfigurationCentral_getInstance();
        jtemp14 = gameConfigurationCentral.COLLIDE_DAMAGE.getValue();
        jtemp15 = gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue();
        jtemp16 = gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue();
        jtemp17 = gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue();
        this.COMPETITION_VALUE = jtemp14.intValue() + jtemp15.intValue() + jtemp16.intValue() + jtemp17.intValue();
        this.COMPETITION_VALUE = (this.COMPETITION_VALUE >> 2);
   }
   virtual int getCompetitionValue()
   {
        return this.COMPETITION_VALUE;
   }
};

GameConfigurationUtil GameConfigurationUtil_instance;

void GameConfigurationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameConfigurationUtil_instance = (GameConfigurationUtil { }).jinit_GameConfigurationUtil_0();
}

GameConfigurationUtil GameConfigurationUtil_getInstance()
{
        return (GameConfigurationUtil_jclinit(), GameConfigurationUtil_instance);
}


