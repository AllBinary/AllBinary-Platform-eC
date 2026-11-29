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
        CollisionTypeFactory collisionTypeFactory;
        CollisionType collisionType;
        collisionTypeFactory = CollisionTypeFactory_getInstance();
        
        collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (collisionType == collisionTypeFactory.PICKUP) {
            CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer;
            collidableDestroyableDamageableLayer = (((CollidableDestroyableDamageableLayer)(ownerLayer)));
            
            collidableDestroyableDamageableLayer.getPickupBehavior().doPickupLayer(((JObject)(collidableInterfaceCompositeInterface)));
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
        JObject ownerVehicleLayerInterface;
        VehicleProperties ownerVehicleProperties;
        VehicleProperties vehicleProperties;
        int64 impactVelocityX;
        int64 impactVelocityY;
        ownerVehicleLayerInterface = (((JObject)(ownerLayer)));
        ownerVehicleProperties = ((VehicleProperties)((void * (*)(void *))JR_method(ownerVehicleLayerInterface, "getVehicleProperties"))(ownerVehicleLayerInterface));
        vehicleProperties = ((VehicleProperties)((void * (*)(void *))JR_method(vehiclePropertiesCompositeInterface, "getVehicleProperties"))(vehiclePropertiesCompositeInterface));
        
        
        
        
        impactVelocityX = ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
        
        
        
        
        impactVelocityY = ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
        if (impactVelocityX != 0LL) {
            this.halfImpactVelocityX = (impactVelocityX >> 1);
            
            
            ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityX);
            
            
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityX);
        } else {
        }
        if (impactVelocityY != 0LL) {
            this.halfImpactVelocityY = (impactVelocityY >> 1);
            
            
            ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().addlong(this.halfImpactVelocityY);
            
            
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityY);
        } else {
        }
        this.collideFriction(ownerVehicleLayerInterface);
        this.collideFriction(vehiclePropertiesCompositeInterface);
        this.totalImpactVelocity = impactVelocityX + impactVelocityY;
   }
   void collideFriction(JObject vehiclePropertiesCompositeInterface)
   {
        VehicleFrictionProperties vehicleFrictionProperties;
        
        vehicleFrictionProperties = ((VehicleProperties)((void * (*)(void *))JR_method(vehiclePropertiesCompositeInterface, "getVehicleProperties"))(vehiclePropertiesCompositeInterface)).getVehicleFrictionProperties();
        
        
        
        ((VehicleProperties)((void * (*)(void *))JR_method(vehiclePropertiesCompositeInterface, "getVehicleProperties"))(vehiclePropertiesCompositeInterface)).getVehicleFrictionProperties().friction(((VehicleProperties)((void * (*)(void *))JR_method(vehiclePropertiesCompositeInterface, "getVehicleProperties"))(vehiclePropertiesCompositeInterface)).getVelocityProperties(), vehicleFrictionProperties.getCrashFrictionNominator());
   }
};


void CollidableVehicleBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


