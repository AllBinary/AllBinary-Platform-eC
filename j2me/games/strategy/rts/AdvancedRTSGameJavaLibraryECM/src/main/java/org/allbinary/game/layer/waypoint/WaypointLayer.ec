/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.waypoint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdvancedRTSGameLayer"
import "AdvancedRTSProperties"
import "Health"
import "NullRTSFormInputFactory"
import "TileLayerPositionIntoViewPosition"
import "CollidableWaypointBehavior"
import "Waypoint"
import "AttackSound"
import "RemoteInfo"
import "PathFindingLayerInterface"
import "Group"
import "AnimationInterfaceFactoryInterface"
import "ProceduralAnimationInterfaceFactoryInterface"
import "Rectangle"
import "RTSPlayerLayerInterface"
import "Graphics"
import "AllBinaryLayerManager"
import "WaypointCellPositionHistory"

public class WaypointLayer : AdvancedRTSGameLayer
{
public:
   WaypointLayer jinit_WaypointLayer_10(RemoteInfo remoteInfo, JObject parentLayer, Group * groupInterface, JString rootName, JString name, JObject animationInterfaceFactoryInterface, JObject proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y)
   {
      WaypointBehaviorBase jtemp1;
      {
        jinit_AdvancedRTSGameLayer_18(remoteInfo, parentLayer, AdvancedRTSProperties_createProperties(), (void *)(groupInterface), rootName, name, (Health { }).jinit_Health_1(1000), NullRTSFormInputFactory_getInstance(), animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, (TileLayerPositionIntoViewPosition { }).jinit_TileLayerPositionIntoViewPosition_0());
        this.setCollidableInferface((CollidableWaypointBehavior { }).jinit_CollidableWaypointBehavior_1(true));
        jtemp1 = this.getWaypointBehavior();
        jtemp1.setWaypoint((Waypoint { }).jinit_Waypoint_2(this, AttackSound_getInstance()));
        this.setAnimationInterface(this.indexedButShouldBeRotationAnimationInterface);
      }
      return this;
   }
   virtual void construct(JObject rtsPlayerLayerInterface)
   {
        this.percentCompleteP = 100;
        this.initVisibility(rtsPlayerLayerInterface);
   }
   virtual void paint(Graphics graphics)
   {
        if (this.isVisible()) {
            AdvancedRTSGameLayer::paint(graphics);
        }
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.indexedButShouldBeRotationAnimationInterface.nextFrame();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("processTick"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void damage(int damage, int damageType)
   {
   }
   virtual int getDamage(int damageType)
   {
        return 0;
   }
   virtual void setDestroyed(bool destroyed)
   {
      WaypointCellPositionHistory jtemp2;
        AdvancedRTSGameLayer::setDestroyed(destroyed);
        if (this.isDestroyed()) {
            jtemp2 = WaypointCellPositionHistory_getInstance();
            jtemp2.removeLayer(this);
        }
   }
   virtual int getType()
   {
        return WaypointLayer_getStaticType();
   }
   virtual bool isSelfUpgradeable()
   {
        return false;
   }
};


void WaypointLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

int WaypointLayer_getStaticType()
{
        return 4;
}


