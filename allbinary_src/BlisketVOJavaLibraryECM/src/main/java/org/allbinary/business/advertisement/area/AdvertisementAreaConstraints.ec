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
// package org.allbinary.business.advertisement.area
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdvertisementAreaConstraintsInterface"
import "DisplayInBrowserContraintsInterface"
import "TwoDimensionalConstraintInterface"
import "DomSearchHelper"
import "AdvertisementAreaData"
import "Node"
import "DisplayInBrowserContraints"
import "TwoDimensionalConstraint"
import "Document"

public class AdvertisementAreaConstraints : JObject
{
public:
   JObject displayInBrowserContraintsInterface;
   JObject twoDimensionConstraintsInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AdvertisementAreaConstraintsInterface") || JObject::jimplements(jname);
   }
   AdvertisementAreaConstraints jinit_AdvertisementAreaConstraints_1(Document document)
   {
      AdvertisementAreaData jtemp1;
      jinit_JObject_0();
      {
        Node node;
        jtemp1 = AdvertisementAreaData_getInstance();
        node = DomSearchHelper_getNode(jtemp1.NAME, document.getChildNodes());
        this.displayInBrowserContraintsInterface = (DisplayInBrowserContraints { }).jinit_DisplayInBrowserContraints_1(node);
        this.twoDimensionConstraintsInterface = (TwoDimensionalConstraint { }).jinit_TwoDimensionalConstraint_1(node);
      }
      return this;
   }
   virtual void setDisplayInBrowserContraints(JObject displayInBrowserContraintsInterface)
   {
        this.displayInBrowserContraintsInterface = displayInBrowserContraintsInterface;
   }
   virtual void getTwoDimensionContraints_1(JObject twoDimensionConstraintsInterface)
   {
        this.twoDimensionConstraintsInterface = twoDimensionConstraintsInterface;
   }
   virtual JObject getDisplayInBrowserContraints()
   {
        return this.displayInBrowserContraintsInterface;
   }
   virtual JObject getTwoDimensionContraints()
   {
        return this.twoDimensionConstraintsInterface;
   }
};


void AdvertisementAreaConstraints_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


