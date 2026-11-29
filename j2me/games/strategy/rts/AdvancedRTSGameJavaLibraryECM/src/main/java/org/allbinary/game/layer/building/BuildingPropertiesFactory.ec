/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer.building
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BuildingLayer"
import "NullPaintable"
import "Paintable"
import "DamageFloaters"
import "Features"
import "GameFeatureFactory"
import "PtsDamageFloaters"
import "HealthBar"
import "HealthBarTwodAnimation"
import "AllBinaryLayer"
import "BasicHudFactory"
import "StdUtil"
import "ABHashtable"
import "TrackingEvent"

public class BuildingPropertiesFactory : JObject
{
public:
   Paintable damageFloatersPaintableInterface;

   void jfields_BuildingPropertiesFactory()
   {
    this.damageFloatersPaintableInterface = NullPaintable_getInstance();
   }

   BuildingPropertiesFactory jinit_BuildingPropertiesFactory_0()
   {
      jinit_JObject_0();
      jfields_BuildingPropertiesFactory();
      return this;
   }
   virtual int getEfficiencyPerLevel(BuildingLayer buildingLayer)
   {
        return 10000 / buildingLayer.getMaxLevel() + 10000 % buildingLayer.getMaxLevel();
   }
   virtual DamageFloaters getDamageFloaters(BuildingLayer buildingLayer)
   {
      Features jtemp1;
      GameFeatureFactory jtemp2;
        DamageFloaters damageFloaters;
        damageFloaters = DamageFloaters_getInstance();
        jtemp2 = GameFeatureFactory_getInstance();
        jtemp1 = Features_getInstance();
        if (jtemp1.isFeature(jtemp2.DAMAGE_FLOATERS)) {
            damageFloaters = (PtsDamageFloaters { }).jinit_PtsDamageFloaters_1(buildingLayer);
            this.damageFloatersPaintableInterface = damageFloaters;
        } else {
            damageFloaters = (DamageFloaters { }).jinit_DamageFloaters_0();
        }
        return damageFloaters;
   }
   virtual Paintable getHealthBar(BuildingLayer buildingLayer)
   {
      Features jtemp3;
      GameFeatureFactory jtemp4;
      BasicHudFactory jtemp5;
        Paintable healthBar;
        healthBar = NullPaintable_getInstance();
        jtemp4 = GameFeatureFactory_getInstance();
        jtemp3 = Features_getInstance();
        if (jtemp3.isFeature(jtemp4.HEALTH_BARS)) {
            jtemp5 = BasicHudFactory_getInstance();
            healthBar = (HealthBar { }).jinit_HealthBar_4(buildingLayer, buildingLayer.getHealthInterface(), (HealthBarTwodAnimation { }).jinit_HealthBarTwodAnimation_2(((AllBinaryLayer)(buildingLayer)), jtemp5.BOTTOMLEFT), -1);
        }
        return healthBar;
   }
   virtual ABHashtable getHashtable()
   {
      StdUtil jtemp6;
        jtemp6 = StdUtil_getInstance();
        return jtemp6.createHashtable();
   }
   virtual TrackingEvent getTrackingEvent(BuildingLayer buildingLayer)
   {
        return (TrackingEvent { }).jinit_TrackingEvent_1(buildingLayer);
   }
};

BuildingPropertiesFactory BuildingPropertiesFactory_instance;

void BuildingPropertiesFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BuildingPropertiesFactory_instance = (BuildingPropertiesFactory { }).jinit_BuildingPropertiesFactory_0();
}

BuildingPropertiesFactory BuildingPropertiesFactory_getInstance()
{
        return (BuildingPropertiesFactory_jclinit(), BuildingPropertiesFactory_instance);
}


