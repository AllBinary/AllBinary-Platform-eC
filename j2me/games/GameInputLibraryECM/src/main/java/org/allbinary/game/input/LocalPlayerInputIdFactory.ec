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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "StringMaker"
import "AnalogLocationInputFactory"

public class LocalPlayerInputIdFactory : JObject
{
public:
   LogUtil logUtil;
   int MAX_NUMBER_OF_PLAYERS;
   int MAX_FAST_DEVICEID;
   int * deviceIdToplayerId;
   int * playerIdToDeviceId;
   bool * playersInPlay;
   int totalDevicesMapped;

   void jfields_LocalPlayerInputIdFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.MAX_NUMBER_OF_PLAYERS = 6;
    this.MAX_FAST_DEVICEID = 65;
    this.deviceIdToplayerId = ((int *) JR_newArray(sizeof(int), this.MAX_FAST_DEVICEID));
    this.playerIdToDeviceId = ((int *) JR_newArray(sizeof(int), this.MAX_NUMBER_OF_PLAYERS));
    this.playersInPlay = ((bool *) JR_newArray(sizeof(bool), this.MAX_NUMBER_OF_PLAYERS));
    this.totalDevicesMapped = 0;
   }
   LocalPlayerInputIdFactory jinit_LocalPlayerInputIdFactory_0()
   {
      jinit_JObject_0();
      jfields_LocalPlayerInputIdFactory();
      {
        { int index; for (index = JR_len(this.deviceIdToplayerId) - 1; index >= 0; index--) {
            this.deviceIdToplayerId[JR_index((void *)(this.deviceIdToplayerId), index)] = -1;
        } }
      }
      return this;
   }
   virtual int getDeviceId(int playerInputId)
   {
        return this.playerIdToDeviceId[JR_index((void *)(this.playerIdToDeviceId), playerInputId)];
   }
   virtual int getPlayerForDevice(int deviceId)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      AnalogLocationInputFactory jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
        int index;
        index = 0;
        if (deviceId < this.MAX_FAST_DEVICEID) {
            int playerInputId;
            playerInputId = this.deviceIdToplayerId[JR_index((void *)(this.deviceIdToplayerId), deviceId)];
            if (playerInputId != -1) {
                return playerInputId;
            }
        } else {
            for (index = this.totalDevicesMapped - 1; index >= 0; index--) {
                if (this.playerIdToDeviceId[JR_index((void *)(this.playerIdToDeviceId), index)] == deviceId) {
                    return index;
                }
            }
        }
        index = this.totalDevicesMapped;
        if (deviceId < this.MAX_FAST_DEVICEID) {
            this.deviceIdToplayerId[JR_index((void *)(this.deviceIdToplayerId), deviceId)] = index;
        } else {
            jtemp4 = (StringMaker { }).jinit_StringMaker_0();
            jtemp3 = jtemp4.append(JR_lit("Added DeviceId: "));
            jtemp2 = jtemp3.appendint(deviceId);
            jtemp1 = jtemp2.append(JR_lit(" beyond fast Id list"));
            this.logUtil.putF(jtemp1.toString(), this, JR_lit("getPlayerForDevice"));
        }
        this.playerIdToDeviceId[JR_index((void *)(this.playerIdToDeviceId), index)] = deviceId;
        jtemp5 = AnalogLocationInputFactory_getInstance();
        jtemp5.addPlayer(this.totalDevicesMapped);
        this.totalDevicesMapped++;
        jtemp12 = (StringMaker { }).jinit_StringMaker_0();
        jtemp11 = jtemp12.append(JR_lit("Added DeviceId: "));
        jtemp10 = jtemp11.appendint(deviceId);
        jtemp9 = jtemp10.append(JR_lit(" at: "));
        jtemp8 = jtemp9.appendint(index);
        jtemp7 = jtemp8.append(JR_lit(" Total: "));
        jtemp6 = jtemp7.appendint(this.totalDevicesMapped);
        this.logUtil.putF(jtemp6.toString(), this, JR_lit("getPlayerForDevice"));
        return index;
   }
   virtual int getTotalDevicesInPlay()
   {
        int total;
        total = 0;
        { int index; for (index = this.totalDevicesMapped - 1; index >= 0; index--) {
            if (this.playersInPlay[JR_index((void *)(this.playersInPlay), index)] == true) {
                total++;
            }
        } }
        return total;
   }
   virtual bool isPlayerInPlay(int playerInputId)
   {
        return this.playersInPlay[JR_index((void *)(this.playersInPlay), playerInputId)];
   }
   virtual void setPlayerInPlay(int playerInputId)
   {
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
        jtemp15 = (StringMaker { }).jinit_StringMaker_0();
        jtemp14 = jtemp15.append(JR_lit("Setting PlayerInPlay with playerInputId: "));
        jtemp13 = jtemp14.appendint(playerInputId);
        this.logUtil.putF(jtemp13.toString(), this, JR_lit("setPlayerInPlay"));
        this.playersInPlay[JR_index((void *)(this.playersInPlay), playerInputId)] = 1;
   }
   virtual void setPlayerOutOfPlay(int playerInputId)
   {
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
        jtemp18 = (StringMaker { }).jinit_StringMaker_0();
        jtemp17 = jtemp18.append(JR_lit("Setting PlayerOutOfPlay with playerInputId: "));
        jtemp16 = jtemp17.appendint(playerInputId);
        this.logUtil.putF(jtemp16.toString(), this, JR_lit("setPlayerOutOfPlay"));
        this.playersInPlay[JR_index((void *)(this.playersInPlay), playerInputId)] = 0;
   }
   virtual bool * getPlayersInPlay()
   {
        return this.playersInPlay;
   }
};

LocalPlayerInputIdFactory LocalPlayerInputIdFactory_instance;

void LocalPlayerInputIdFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LocalPlayerInputIdFactory_instance = (LocalPlayerInputIdFactory { }).jinit_LocalPlayerInputIdFactory_0();
}

LocalPlayerInputIdFactory LocalPlayerInputIdFactory_getInstance()
{
        return (LocalPlayerInputIdFactory_jclinit(), LocalPlayerInputIdFactory_instance);
}


