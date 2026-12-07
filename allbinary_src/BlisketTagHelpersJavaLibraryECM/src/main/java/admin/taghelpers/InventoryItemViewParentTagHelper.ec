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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ValidationViewHelper"
import "TransformInterface"
import "InventoryItemView"
import "StringMaker"
import "HelperTag"
import "DownloadableInventoryItemView"
import "RequestMapInterface"

public class InventoryItemViewParentTagHelper : JObject
{
public:

   InventoryItemViewParentTagHelper jinit_InventoryItemViewParentTagHelper_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual InventoryItemView getInventoryItemView(HelperTag inventoryTag)
   {
      JObject jtemp2;
        if (inventoryTag != null) {
            ValidationViewHelper validationViewHelper;
            JObject viewObject;
            this.checkForValidationViewHelper(inventoryTag.getHelper());
            validationViewHelper = ((ValidationViewHelper)(inventoryTag.getHelper()));
            viewObject = validationViewHelper.getViewObject();
            if (((int (*)(void *))JR_method(viewObject, "getTypeId"))(viewObject) != (InventoryItemView_jclinit(), InventoryItemView_TYPE_ID)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Must have "));
                stringBuffer.append(JR_lit("InventoryItemView and not: "));
                jtemp2 = inventoryTag.getHelper();
                
                stringBuffer.append(JR_getClass(jtemp2).getName());
                JR_throw((Exception { }).jinit_Exception_1(stringBuffer.toString()));
            }
            return ((InventoryItemView)(viewObject));
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Must have parent tag.")));
        }
   }
   virtual DownloadableInventoryItemView getDownloadableInventoryItemView(HelperTag inventoryTag)
   {
      JObject jtemp4;
        if (inventoryTag != null) {
            ValidationViewHelper validationViewHelper;
            JObject viewObject;
            this.checkForValidationViewHelper(inventoryTag.getHelper());
            validationViewHelper = ((ValidationViewHelper)(inventoryTag.getHelper()));
            viewObject = validationViewHelper.getViewObject();
            if (((int (*)(void *))JR_method(viewObject, "getTypeId"))(viewObject) != (DownloadableInventoryItemView_jclinit(), DownloadableInventoryItemView_TYPE_ID)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Must have "));
                stringBuffer.append(JR_lit("DownloadableInventoryItemView and not: "));
                jtemp4 = inventoryTag.getHelper();
                
                stringBuffer.append(JR_getClass(jtemp4).getName());
                JR_throw((Exception { }).jinit_Exception_1(stringBuffer.toString()));
            }
            return ((DownloadableInventoryItemView)(viewObject));
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Must have parent tag.")));
        }
   }
   virtual JObject getRequestMapInterface(HelperTag inventoryTag)
   {
      JObject jtemp6;
        if (inventoryTag != null) {
            ValidationViewHelper validationViewHelper;
            JObject viewObject;
            this.checkForValidationViewHelper(inventoryTag.getHelper());
            validationViewHelper = ((ValidationViewHelper)(inventoryTag.getHelper()));
            viewObject = validationViewHelper.getViewObject();
            if (((int (*)(void *))JR_method(viewObject, "getTypeId"))(viewObject) != (InventoryItemView_jclinit(), InventoryItemView_TYPE_ID) && ((int (*)(void *))JR_method(viewObject, "getTypeId"))(viewObject) != (DownloadableInventoryItemView_jclinit(), DownloadableInventoryItemView_TYPE_ID)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Must have "));
                stringBuffer.append(JR_lit("specific TYPE_ID and not: "));
                jtemp6 = inventoryTag.getHelper();
                
                stringBuffer.append(JR_getClass(jtemp6).getName());
                JR_throw((Exception { }).jinit_Exception_1(stringBuffer.toString()));
            }
            return ((JObject)(viewObject));
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Must have parent tag.")));
        }
   }
   virtual void checkForValidationViewHelper(JObject helperObject)
   {
        if (!(JR_isA(helperObject, class(ValidationViewHelper)))) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Must have "));
            stringBuffer.append(JR_lit("ValidationViewHelper"));
            stringBuffer.append(JR_lit("and not: "));
            
            stringBuffer.append(JR_getClass(helperObject).getName());
            JR_throw((Exception { }).jinit_Exception_1(stringBuffer.toString()));
        }
   }
};

InventoryItemViewParentTagHelper InventoryItemViewParentTagHelper_instance;

void InventoryItemViewParentTagHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InventoryItemViewParentTagHelper_instance = (InventoryItemViewParentTagHelper { }).jinit_InventoryItemViewParentTagHelper_0();
}

InventoryItemViewParentTagHelper InventoryItemViewParentTagHelper_getInstance()
{
        return (InventoryItemViewParentTagHelper_jclinit(), InventoryItemViewParentTagHelper_instance);
}


