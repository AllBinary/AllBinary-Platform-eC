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
// package org.allbinary.game.layer.pickup
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MultiPlayerGameLayer"
import "PickedUpLayerInterface"
import "PickupableInterface"
import "CountedPickedUpLayerInterfaceFactory"
import "PickedUpLayerInterfaceFactoryInterface"
import "NullAnimationFactory"
import "Animation"
import "BasicGroupFactory"
import "CollidableAlwaysPickupNeverCollideBehaviorFactory"
import "RemoteInfo"
import "Rectangle"
import "ViewPositionBase"
import "Graphics"
import "DestroyedLayerProcessor"
import "OpenGLSurfaceChangedInterface"
import "GL"

public class PickupLayer : MultiPlayerGameLayer
{
public:
   JObject pickedUpLayerInterfaceFactoryInterface;
   bool destroyed;
   Animation animationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PickedUpLayerInterface") || !strcmp(jname, "PickupableInterface") || !strcmp(jname, "LayerInterface") || !strcmp(jname, "NamedInterface") || !strcmp(jname, "PaintableInterface") || !strcmp(jname, "GroupInterfaceCompositeInterface") || !strcmp(jname, "PositionInterface") || MultiPlayerGameLayer::jimplements(jname);
   }

   void jfields_PickupLayer()
   {
      NullAnimationFactory jtemp1;
    this.pickedUpLayerInterfaceFactoryInterface = (CountedPickedUpLayerInterfaceFactory_jclinit(), CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY);
    jtemp1 = NullAnimationFactory_getFactoryInstance();
    this.animationInterface = jtemp1.getInstance1(0);
   }
   PickupLayer jinit_PickupLayer_7(JString name, RemoteInfo remoteInfo, int total, JObject pickedUpLayerInterfaceFactoryInterface, Animation animationInterface, Rectangle rectangle, ViewPositionBase viewPosition)
   {
      BasicGroupFactory jtemp2;
      CollidableAlwaysPickupNeverCollideBehaviorFactory jtemp3;
      {
        jtemp2 = BasicGroupFactory_getInstance();
        jinit_MultiPlayerGameLayer_5(remoteInfo, (void *)(jtemp2.NONE_ARRAY), name, rectangle, viewPosition);
        jfields_PickupLayer();
        jtemp3 = CollidableAlwaysPickupNeverCollideBehaviorFactory_getInstance();
        this.setCollidableInferface(jtemp3.createBehavior());
        this.setLayerWidth(10);
        this.setLayerHeight(10);
        this.init(pickedUpLayerInterfaceFactoryInterface, animationInterface);
      }
      return this;
   }
   virtual void init(JObject pickedUpLayerInterfaceFactoryInterface, Animation animationInterface)
   {
        this.pickedUpLayerInterfaceFactoryInterface = pickedUpLayerInterfaceFactoryInterface;
        this.animationInterface = animationInterface;
        this.setDestroyed(false);
   }
   virtual void initXYZ(int x, int y, int z)
   {
        this.setPosition(x, y, z);
   }
   virtual void paint(Graphics graphics)
   {
        ViewPositionBase viewPosition;
        int viewX;
        int viewY;
        viewPosition = this.getViewPosition();
        viewX = viewPosition.getX();
        viewY = viewPosition.getY();
        this.animationInterface.paintXY(graphics, viewX, viewY);
   }
   virtual void paintThreed(Graphics graphics)
   {
        ViewPositionBase viewPosition;
        int viewX;
        int viewY;
        viewPosition = this.getViewPosition();
        viewX = viewPosition.getX();
        viewY = viewPosition.getY();
        this.animationInterface.paintThreedXYZ(graphics, viewX, viewY, 3);
   }
   virtual JObject getPickedUpLayerInterfaceFactoryInterface()
   {
        return this.pickedUpLayerInterfaceFactoryInterface;
   }
   virtual void setPickedUp()
   {
        this.setDestroyed(true);
   }
   virtual bool isDestroyed()
   {
        return this.destroyed;
   }
   virtual void setDestroyed(bool destroyed)
   {
      BasicLayerProcessor jtemp4;
        this.destroyed = destroyed;
        if (this.isDestroyed()) {
            jtemp4 = DestroyedLayerProcessor_getInstance();
            jtemp4.add(this);
        }
   }
   virtual void damage(int damage, int damageType)
   {
   }
   virtual int getDamage(int damageType)
   {
        return 0;
   }
   virtual void set_(JObject gl)
   {
        JObject openGLSurfaceChangedInterface;
        openGLSurfaceChangedInterface = ((JObject)(this.animationInterface));
        ((void (*)(void *, void *))JR_method(openGLSurfaceChangedInterface, "set_"))(openGLSurfaceChangedInterface, gl);
   }
};


void PickupLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


