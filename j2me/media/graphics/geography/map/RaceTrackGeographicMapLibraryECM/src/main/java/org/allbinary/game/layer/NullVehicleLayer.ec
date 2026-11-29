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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "VehicleLayerInterface"
import "Group"
import "VehicleProperties"
import "BasicArrayList"
import "BasicDecimal"
import "RotationAnimation"
import "GeographicMapCellPositionTracking"
import "GeographicMapCellHistory"
import "Graphics"

public class NullVehicleLayer : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VehicleLayerInterface") || !strcmp(jname, "LayerInterface") || !strcmp(jname, "VehiclePropertiesCompositeInterface") || !strcmp(jname, "NamedInterface") || !strcmp(jname, "PaintableInterface") || !strcmp(jname, "GroupInterfaceCompositeInterface") || !strcmp(jname, "PositionInterface") || JObject::jimplements(jname);
   }

   NullVehicleLayer jinit_NullVehicleLayer_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JString getName()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual Group * getGroupInterface()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setPosition(int x, int y, int z)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getHeight()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getWidth()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getHalfHeight()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getHalfWidth()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getXP()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getYP()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getZP()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getX2()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getY2()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getZ2()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isVisible()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void moveDXYZ(int dx, int dy, int dz)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setVisible(bool visible)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool implmentsTickableInterface()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool implmentsCollidableInterface()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool implmentsGameInputInterface()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool implmentsArtificialIntelligenceCompositeInterface()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getType()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual VehicleProperties getVehicleProperties()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicArrayList getGameKeyEventList()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicDecimal getSpeedBasicDecimal()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isReadyForExplosion()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual RotationAnimation getRotationAnimationInterface()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setRotationAnimationInterface(RotationAnimation animationInterface)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isDestroyed()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isFinish()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getFinalPosition()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void handleFinish()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GeographicMapCellPositionTracking getGeographicMapCellPositionTracking()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GeographicMapCellHistory * getGeographicMapCellHistoryArray()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setGeographicMapCellHistoryArray(GeographicMapCellHistory * geographicMapCellHistory)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void paint(Graphics graphics)
   {
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
};

NullVehicleLayer NullVehicleLayer_NULL_VEHICLE_LAYER;

void NullVehicleLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullVehicleLayer_NULL_VEHICLE_LAYER = (NullVehicleLayer { }).jinit_NullVehicleLayer_0();
}


