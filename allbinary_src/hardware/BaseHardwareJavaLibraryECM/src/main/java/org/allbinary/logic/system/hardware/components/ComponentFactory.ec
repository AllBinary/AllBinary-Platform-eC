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
// package org.allbinary.logic.system.hardware.components
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Component"
import "CommonStrings"

public class ComponentFactory : JObject
{
public:
   Component VGA;
   Component IDE;
   Component SCSI;
   Component BRIDGE;
   Component ETHERNET;
   Component USB;
   Component MULTIMEDIA;
   Component PCI;
   Component RAID;
   Component SMBUS;
   Component PIC;
   Component Class_;
   Component UNKNOWN;

   void jfields_ComponentFactory()
   {
      CommonStrings jtemp1;
    this.VGA = (Component { }).jinit_Component_1(JR_lit("VGA"));
    this.IDE = (Component { }).jinit_Component_1(JR_lit("IDE"));
    this.SCSI = (Component { }).jinit_Component_1(JR_lit("SCSI"));
    this.BRIDGE = (Component { }).jinit_Component_1(JR_lit("bridge"));
    this.ETHERNET = (Component { }).jinit_Component_1(JR_lit("Ethernet"));
    this.USB = (Component { }).jinit_Component_1(JR_lit("USB"));
    this.MULTIMEDIA = (Component { }).jinit_Component_1(JR_lit("Multimedia"));
    this.PCI = (Component { }).jinit_Component_1(JR_lit("PCI"));
    this.RAID = (Component { }).jinit_Component_1(JR_lit("RAID"));
    this.SMBUS = (Component { }).jinit_Component_1(JR_lit("SMBus"));
    this.PIC = (Component { }).jinit_Component_1(JR_lit("PIC"));
    this.Class_ = (Component { }).jinit_Component_1(JR_lit("Class"));
    jtemp1 = CommonStrings_getInstance();
    this.UNKNOWN = (Component { }).jinit_Component_1(jtemp1.UNKNOWN);
   }

   ComponentFactory jinit_ComponentFactory_0()
   {
      jinit_JObject_0();
      jfields_ComponentFactory();
      return this;
   }
};

ComponentFactory ComponentFactory_instance;

void ComponentFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ComponentFactory_instance = (ComponentFactory { }).jinit_ComponentFactory_0();
}

ComponentFactory ComponentFactory_getInstance()
{
        return (ComponentFactory_jclinit(), ComponentFactory_instance);
}


