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
import "BuildingPropertiesFactory"
import "BuildingLayer"
import "DamageFloaters"
import "NullPaintable"
import "Paintable"
import "StdUtil"
import "ABHashtable"
import "TrackingEvent"
import "TrackingEventHandler"

public class SimulatedBuildingPropertiesFactory : BuildingPropertiesFactory
{
public:

   SimulatedBuildingPropertiesFactory jinit_SimulatedBuildingPropertiesFactory_0()
   {
      jinit_BuildingPropertiesFactory_0();
      return this;
   }
   virtual int getEfficiencyPerLevel(BuildingLayer buildingLayer)
   {
        return 0;
   }
   virtual DamageFloaters getDamageFloaters(BuildingLayer buildingLayer)
   {
        DamageFloaters damageFloaters;
        damageFloaters = DamageFloaters_getInstance();
        this.damageFloatersPaintableInterface = damageFloaters;
        return damageFloaters;
   }
   virtual Paintable getHealthBar(BuildingLayer buildingLayer)
   {
        return NullPaintable_getInstance();
   }
   virtual ABHashtable getHashtable()
   {
      StdUtil jtemp1;
        jtemp1 = StdUtil_getInstance();
        return jtemp1.NULL_TABLE;
   }
   virtual TrackingEvent getTrackingEvent(BuildingLayer buildingLayer)
   {
        return (TrackingEvent { }).jinit_TrackingEvent_1(TrackingEventHandler_getInstance());
   }
};

SimulatedBuildingPropertiesFactory SimulatedBuildingPropertiesFactory_instanceC;

void SimulatedBuildingPropertiesFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SimulatedBuildingPropertiesFactory_instanceC = (SimulatedBuildingPropertiesFactory { }).jinit_SimulatedBuildingPropertiesFactory_0();
}

SimulatedBuildingPropertiesFactory SimulatedBuildingPropertiesFactory_getInstance()
{
        return (SimulatedBuildingPropertiesFactory_jclinit(), SimulatedBuildingPropertiesFactory_instanceC);
}


