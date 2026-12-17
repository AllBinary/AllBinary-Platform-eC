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
// package org.allbinary.game.combat.weapon
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SimpleWeaponProperties"
import "BasicDecimal"
import "CommonStrings"
import "PreLogUtil"
import "StringMaker"
import "CommonSeps"

public class WeaponProperties : SimpleWeaponProperties
{
public:
   int64 reloadTime;
   int64 targetingTime;
   BasicDecimal speed;
   int64 MAX;
   short ZERO;

   void jfields_WeaponProperties()
   {
    this.speed = (BasicDecimal_jclinit(), BasicDecimal_ZERO_BIGDECIMAL);
    this.MAX = 10240LL;
    this.ZERO = 0;
   }
   WeaponProperties jinit_WeaponProperties_5(int64 reloadTime, int64 targetingTime, int64 speed, int damage, short dissipation)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      jinit_SimpleWeaponProperties_0();
      jfields_WeaponProperties();
      {
        if (speed < this.MAX && speed != 0LL && !WeaponProperties_messageSent) {
            JString MESSAGE;
            CommonStrings commonStrings;
            MESSAGE = JR_lit("Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: ");
            commonStrings = CommonStrings_getInstance();
            jtemp3 = (StringMaker { }).jinit_StringMaker_0();
            jtemp2 = jtemp3.append(MESSAGE);
            jtemp1 = jtemp2.appendlong(speed);
            PreLogUtil_put(jtemp1.toString(), this, commonStrings.CONSTRUCTOR);
            WeaponProperties_messageSent = 1;
        }
        this.setReloadTime(reloadTime);
        this.setTargetingTime(targetingTime);
        this.setDamage(damage);
        this.setDissipation(dissipation);
        this.setSpeed((BasicDecimal { }).jinit_BasicDecimal_1(speed));
        if (dissipation != this.ZERO) {
            int64 unscaledDamage;
            int scaledDissipation;
            int64 value;
            unscaledDamage = this.speed.getUnscaled() * ((int64) damage);
            scaledDissipation = ((int) dissipation) * this.speed.getScaledFactorValue();
            value = (unscaledDamage / ((int64) scaledDissipation));
            this.setRange(((int) (value * 9LL)) / 10);
        }
      }
      return this;
   }
   void setReloadTime(int64 reloadTime)
   {
        this.reloadTime = reloadTime;
   }
   virtual int64 getReloadTime()
   {
        return this.reloadTime;
   }
   void setTargetingTime(int64 targetingTime)
   {
        this.targetingTime = targetingTime;
   }
   virtual int64 getTargetingTime()
   {
        return this.targetingTime;
   }
   virtual BasicDecimal getSpeed()
   {
        return this.speed;
   }
   virtual void setSpeed(BasicDecimal speed)
   {
        this.speed = speed;
   }
   virtual int getDamageI(int range)
   {
        return this.getDamage() - ((((int) this.getDissipation()) * range) / this.speed.getScaled());
   }
   virtual JString * toStringArray()
   {
      int jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      int jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      int jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
        int index;
        JString * stringArray;
        StringMaker stringBuffer;
        index = 0;
        stringArray = ((JString *) JR_newArray(sizeof(JString), 3));
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp6 = stringBuffer.append((WeaponProperties_jclinit(), WeaponProperties_DAMAGE));
        jtemp4 = index; index++;
        jtemp5 = jtemp6.appendint(this.getDamage());
        stringArray[JR_index((void *)(stringArray), jtemp4)] = jtemp5.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        jtemp9 = stringBuffer.append((WeaponProperties_jclinit(), WeaponProperties_RANGE));
        jtemp7 = index; index++;
        jtemp8 = jtemp9.appendint(this.getRange());
        stringArray[JR_index((void *)(stringArray), jtemp7)] = jtemp8.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        jtemp12 = stringBuffer.append((WeaponProperties_jclinit(), WeaponProperties_RELOAD));
        jtemp10 = index; index++;
        jtemp11 = jtemp12.appendlong(this.getReloadTime());
        stringArray[JR_index((void *)(stringArray), jtemp10)] = jtemp11.toString();
        return stringArray;
   }
   virtual JString toString()
   {
      StringMaker jtemp13;
      CommonSeps jtemp14;
      StringMaker jtemp15;
      CommonSeps jtemp16;
      StringMaker jtemp17;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp13 = stringBuffer.append((WeaponProperties_jclinit(), WeaponProperties_DAMAGE));
        jtemp13.appendint(this.getDamage());
        jtemp14 = CommonSeps_getInstance();
        stringBuffer.append(jtemp14.SPACE);
        jtemp15 = stringBuffer.append((WeaponProperties_jclinit(), WeaponProperties_RANGE));
        jtemp15.appendint(this.getRange());
        jtemp16 = CommonSeps_getInstance();
        stringBuffer.append(jtemp16.SPACE);
        jtemp17 = stringBuffer.append((WeaponProperties_jclinit(), WeaponProperties_RELOAD));
        jtemp17.appendlong(this.getReloadTime());
        return stringBuffer.toString();
   }
};

WeaponProperties WeaponProperties_NULL_WEAPON_PROPERTIES;
bool WeaponProperties_messageSent = false;
JString WeaponProperties_DAMAGE;
JString WeaponProperties_RANGE;
JString WeaponProperties_RELOAD;

void WeaponProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WeaponProperties_NULL_WEAPON_PROPERTIES = (WeaponProperties { }).jinit_WeaponProperties_5(0LL, 0LL, 0LL, 0, ((short) 0));
   
   WeaponProperties_DAMAGE = JR_lit("Damage: ");
   
   WeaponProperties_RANGE = JR_lit("Range: ");
   
   WeaponProperties_RELOAD = JR_lit("Reload: ");
}


