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
// package org.allbinary.logic.system.hardware.linux
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HardwareInterface"
import "MediaInterface"
import "BridgeInterface"
import "CpuInterface"
import "EthernetInterface"
import "FireWireInterface"
import "HardDriveControllerInterface"
import "HardDriveInterface"
import "MachineAccessControlAddressInterface"
import "MonitorInterface"
import "UsbInterface"
import "VideoInterface"
import "HardwareComponentInterface"
import "StringUtil"
import "StdUtil"
import "ABHashtable"

public class LinuxHardware : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HardwareInterface") || JObject::jimplements(jname);
   }
   LinuxHardware jinit_LinuxHardware_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getMultimedia(int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getBridge(int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getCpu(int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getEthernet(int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getFireWire(int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getHardDriveController(int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getHardDrive(int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getMachineAccessControlAddress(int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getMonitor(int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getUsb(int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getVideo(int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getComponent(int index)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString toString()
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.EMPTY_STRING;
   }
   virtual bool compareTo(JObject hardwareInterface)
   {
        return true;
   }
   virtual ABHashtable difference(JObject hardwareInterface)
   {
      StdUtil jtemp2;
        jtemp2 = StdUtil_getInstance();
        return jtemp2.NULL_TABLE;
   }
   virtual bool isNextHardware(JString nextLine)
   {
        return false;
   }
};


void LinuxHardware_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


