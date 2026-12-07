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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CollidableDestroyableDamageableBehavior"
import "CollisionTypeFactory"
import "CollisionType"
import "VehiclePropertiesCompositeInterface"
import "CollidableDestroyableDamageableLayer"
import "PickedUpLayerInterface"
import "CollidableCompositeLayer"
import "ForcedLogUtil"
import "CollidableInterfaceCompositeInterface"
import "VehicleProperties"
import "VehicleFrictionProperties"

public class CollidableVehicleBehavior : CollidableDestroyableDamageableBehavior
{
public:
   int64 totalImpactVelocity;
   int64 halfImpactVelocityX;
   int64 halfImpactVelocityY;

   void jfields_CollidableVehicleBehavior()
   {
    this.totalImpactVelocity = 0LL;
   }
   CollidableVehicleBehavior jinit_CollidableVehicleBehavior_1(bool collidable)
   {
      {
        jinit_CollidableDestroyableDamageableBehavior_1(collidable);
        jfields_CollidableVehicleBehavior();
      }
      return this;
   }
   virtual void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
   {
      CollidableBaseBehavior jtemp1;
      PickupBehavior jtemp2;
        CollisionTypeFactory collisionTypeFactory;
        CollisionType collisionType;
        collisionTypeFactory = CollisionTypeFactory_getInstance();
        jtemp1 = collidableInterfaceCompositeInterface.getCollidableInferface();
        collisionType = jtemp1.getCollisionTypeWith(ownerLayer);
        if (collisionType == collisionTypeFactory.PICKUP) {
            CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer;
            collidableDestroyableDamageableLayer = (((CollidableDestroyableDamageableLayer)(ownerLayer)));
            jtemp2 = collidableDestroyableDamageableLayer.getPickupBehavior();
            jtemp2.doPickupLayer(((JObject)(collidableInterfaceCompositeInterface)));
        } else if (collisionType == collisionTypeFactory.COLLISION) {
            CollidableDestroyableDamageableBehavior::collide(ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            this.collideVehicle(ownerLayer, ((JObject)(collidableInterfaceCompositeInterface)));
        }
   }
   virtual void collideInterface(CollidableCompositeLayer ownerLayer, JObject collidableInterfaceCompositeInterface)
   {
        ForcedLogUtil_log(JR_lit("Don't Use Interface Version It Is Slower"), this);
   }
   virtual void collideVehicle(CollidableCompositeLayer ownerLayer, JObject vehiclePropertiesCompositeInterface)
   {
      BasicDecimal jtemp3;
      VelocityProperties jtemp4;
      BasicDecimal jtemp5;
      VelocityProperties jtemp6;
      BasicDecimal jtemp7;
      VelocityProperties jtemp8;
      BasicDecimal jtemp9;
      VelocityProperties jtemp10;
      BasicDecimal jtemp11;
      VelocityProperties jtemp12;
      BasicDecimal jtemp13;
      VelocityProperties jtemp14;
      BasicDecimal jtemp15;
      VelocityProperties jtemp16;
      BasicDecimal jtemp17;
      VelocityProperties jtemp18;
        JObject ownerVehicleLayerInterface;
        VehicleProperties ownerVehicleProperties;
        VehicleProperties vehicleProperties;
        int64 impactVelocityX;
        int64 impactVelocityY;
        ownerVehicleLayerInterface = (((JObject)(ownerLayer)));
        ownerVehicleProperties = ((VehicleProperties)((void * (*)(void *))JR_method(ownerVehicleLayerInterface, "getVehicleProperties"))(ownerVehicleLayerInterface));
        vehicleProperties = ((VehicleProperties)((void * (*)(void *))JR_method(vehiclePropertiesCompositeInterface, "getVehicleProperties"))(vehiclePropertiesCompositeInterface));
        jtemp4 = ownerVehicleProperties.getVelocityProperties();
        jtemp6 = vehicleProperties.getVelocityProperties();
        jtemp3 = jtemp4.getVelocityXBasicDecimalP();
        jtemp5 = jtemp6.getVelocityXBasicDecimalP();
        impactVelocityX = jtemp3.getUnscaled() - jtemp5.getUnscaled();
        jtemp8 = ownerVehicleProperties.getVelocityProperties();
        jtemp10 = vehicleProperties.getVelocityProperties();
        jtemp7 = jtemp8.getVelocityYBasicDecimalP();
        jtemp9 = jtemp10.getVelocityYBasicDecimalP();
        impactVelocityY = jtemp7.getUnscaled() - jtemp9.getUnscaled();
        if (impactVelocityX != 0LL) {
            this.halfImpactVelocityX = (impactVelocityX >> 1);
            jtemp12 = ownerVehicleProperties.getVelocityProperties();
            jtemp11 = jtemp12.getVelocityXBasicDecimalP();
            jtemp11.addlong(this.halfImpactVelocityX);
            jtemp14 = vehicleProperties.getVelocityProperties();
            jtemp13 = jtemp14.getVelocityXBasicDecimalP();
            jtemp13.addlong(this.halfImpactVelocityX);
        } else {
        }
        if (impactVelocityY != 0LL) {
            this.halfImpactVelocityY = (impactVelocityY >> 1);
            jtemp16 = ownerVehicleProperties.getVelocityProperties();
            jtemp15 = jtemp16.getVelocityYBasicDecimalP();
            jtemp15.addlong(this.halfImpactVelocityY);
            jtemp18 = vehicleProperties.getVelocityProperties();
            jtemp17 = jtemp18.getVelocityXBasicDecimalP();
            jtemp17.addlong(this.halfImpactVelocityY);
        } else {
        }
        this.collideFriction(ownerVehicleLayerInterface);
        this.collideFriction(vehiclePropertiesCompositeInterface);
        this.totalImpactVelocity = impactVelocityX + impactVelocityY;
   }
   void collideFriction(JObject vehiclePropertiesCompositeInterface)
   {
      VehicleProperties jtemp19;
      VehicleFrictionProperties jtemp20;
      VehicleProperties jtemp21;
      VehicleProperties jtemp22;
        VehicleFrictionProperties vehicleFrictionProperties;
        jtemp19 = ((VehicleProperties)((void * (*)(void *))JR_method(vehiclePropertiesCompositeInterface, "getVehicleProperties"))(vehiclePropertiesCompositeInterface));
        vehicleFrictionProperties = jtemp19.getVehicleFrictionProperties();
        jtemp22 = ((VehicleProperties)((void * (*)(void *))JR_method(vehiclePropertiesCompositeInterface, "getVehicleProperties"))(vehiclePropertiesCompositeInterface));
        jtemp21 = ((VehicleProperties)((void * (*)(void *))JR_method(vehiclePropertiesCompositeInterface, "getVehicleProperties"))(vehiclePropertiesCompositeInterface));
        jtemp20 = jtemp21.getVehicleFrictionProperties();
        jtemp20.friction(jtemp22.getVelocityProperties(), vehicleFrictionProperties.getCrashFrictionNominator());
   }
};


void CollidableVehicleBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


