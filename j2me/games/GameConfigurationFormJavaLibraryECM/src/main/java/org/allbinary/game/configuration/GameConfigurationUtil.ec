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
        gameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel());
        this.updateChallange(gameOptionsForm, gameConfiguration);
   }
   virtual void update(GameConfigurationGauge gauge)
   {
        GameConfigurationSingleton gameConfigurationSingleton;
        GameConfiguration gameConfiguration;
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        Integer value;
        StringMaker stringBuffer;
        gameConfigurationSingleton = GameConfigurationSingleton_getInstance();
        gameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel());
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        
        value = smallIntegerSingletonFactory.getAt(gauge.getValue() + gameConfiguration.getMinValue().intValue());
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.GAUGE_UPDATE);
        stringBuffer.append(gameConfiguration.getName());
        stringBuffer.append(this.FROM);
        
        stringBuffer.appendint(gameConfiguration.getValue().intValue());
        stringBuffer.append(this.TO);
        stringBuffer.appendint(value.intValue());
        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.UPDATE);
        gameConfiguration.setValue(value);
   }
   virtual void setDefault(GameConfigurationGauge gauge)
   {
        GameConfigurationSingleton gameConfigurationSingleton;
        GameConfiguration gameConfiguration;
        StringMaker stringBuffer;
        gameConfigurationSingleton = GameConfigurationSingleton_getInstance();
        gameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel());
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Gauge Default: "));
        stringBuffer.append(gameConfiguration.getName());
        stringBuffer.append(this.TO);
        
        stringBuffer.appendint(gameConfiguration.getDefaultValue().intValue());
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("setDefault"));
        
        
        gauge.setValue(gameConfiguration.getDefaultValue().intValue() - gameConfiguration.getMinValue().intValue());
        gameConfiguration.setValue(gameConfiguration.getDefaultValue());
   }
   virtual void updateChallange(GameOptionsForm gameOptionsForm, GameConfiguration gameConfiguration)
   {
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
            size = gameOptionsForm.size();
            { int index; for (index = 0; index < size; index++) {
                LcduiItem item;
                item = gameOptionsForm.get_(index);
                if (JR_isA(item, class(GameConfigurationGauge))) {
                    GameConfigurationGauge gauge;
                    JString name;
                    GameConfiguration nextGameConfiguration;
                    gauge = ((GameConfigurationGauge)(item));
                    name = item.getLabel();
                    nextGameConfiguration = gameConfigurationSingleton.getInstanceByName(name);
                    if (nextGameConfiguration == gameConfigurationCentral.COLLIDE_DAMAGE) {
                        
                        
                        gauge.setValue(gameConfigurationCentral.COLLIDE_DAMAGE.getValue().intValue() - gameConfiguration.getMinValue().intValue());
                    } else if (nextGameConfiguration == gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL) {
                        
                        
                        gauge.setValue(gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue().intValue() - gameConfiguration.getMinValue().intValue());
                    } else if (nextGameConfiguration == gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL) {
                        
                        
                        gauge.setValue(gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue().intValue() - gameConfiguration.getMinValue().intValue());
                    } else if (nextGameConfiguration == gameConfigurationCentral.SPEED_CHALLENGE_LEVEL) {
                        
                        
                        gauge.setValue(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue().intValue() - gameConfiguration.getMinValue().intValue());
                    }
                }
            } }
        }
   }
   virtual void updateCompetitionValue()
   {
        GameConfigurationCentral gameConfigurationCentral;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("updateCompetitionValue"));
        gameConfigurationCentral = GameConfigurationCentral_getInstance();
        
        
        
        
        this.COMPETITION_VALUE = gameConfigurationCentral.COLLIDE_DAMAGE.getValue().intValue() + gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue().intValue() + gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue().intValue() + gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue().intValue();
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


