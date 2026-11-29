/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.image.gui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "ImageProcessedVisitor"
import "LogUtil"
import "CommonStrings"
import "CommonSeps"
import "ImageStrings"
import "ImageProcessorInput"
import "BufferedImage"
import "SpriteSplitterUtil"
import "JCheckBox"
import "JTextField"
import "JLabel"
import "Graphics"
import "JButton"
import "JComboBox"
import "DefaultComboBoxModel"
import "ActionListener"
import "ActionEvent"
import "CommonPhoneStrings"
import "GroupLayout"
import "LayoutStyle"
import "File"
import "StringMaker"
import "ImageIO"
import "RenderedImage"
import "StringUtil"
import "IOException"

public class SpriteSplitterImageJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CommonSeps commonSeps;
   ImageStrings imageStrings;
   ImageProcessorInput imageProcessorInput;
   BufferedImage result;
   JButton generateJButton;
   JTextField heightReductionTextField;
   JTextField increaseHeightTextField;
   JTextField increaseWidthTextField;
   JLabel jLabel1;
   JLabel jLabel2;
   JLabel jLabel3;
   JLabel jLabel4;
   JLabel jLabel5;
   JLabel jLabel6;
   JLabel jLabel7;
   JLabel jLabel8;
   JPanel jPanel1;
   JPanel jPanel2;
   JComboBox spriteTypeJComboBox;
   JComboBox totalAnimationsJComboBox;
   JComboBox totalFramesJComboBox;
   JTextField widthReductionTextField;
   JCheckBox writeOverOriginalJCheckBox;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageProcessedVisitor") || !strcmp(jname, "ImageProcessorInputCompositeInterface") || JPanel::jimplements(jname);
   }

   void jfields_SpriteSplitterImageJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.imageStrings = ImageStrings_getInstance();
   }
   SpriteSplitterImageJPanel jinit_SpriteSplitterImageJPanel_1(ImageProcessorInput imageProcessorInput)
   {
      {
        jinit_JPanel_0();
        jfields_SpriteSplitterImageJPanel();
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
      }
      return this;
   }
   virtual void process()
   {
      Thread jtemp1;
        jtemp1 = null /* Java anonymous class of Thread: not converted */;
        jtemp1.start();
   }
   void initComponents()
   {
      SpriteSplitterUtil jtemp2;
      SpriteSplitterUtil jtemp3;
      SpriteSplitterUtil jtemp4;
      CommonPhoneStrings jtemp5;
      CommonPhoneStrings jtemp12;
      CommonPhoneStrings jtemp36;
      CommonPhoneStrings jtemp37;
        int size;
        JString * animationStringArray2;
        JString * animationStringArray;
        GroupLayout jPanel1Layout;
        GroupLayout jPanel2Layout;
        GroupLayout layout;
        this.writeOverOriginalJCheckBox = (JCheckBox { }).jinit_JCheckBox_0();
        this.widthReductionTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel5 = (JLabel { }).jinit_JLabel_0();
        this.jPanel1 = null /* Java anonymous class of JPanel: not converted */;
        this.jLabel4 = (JLabel { }).jinit_JLabel_0();
        this.jLabel6 = (JLabel { }).jinit_JLabel_0();
        this.heightReductionTextField = (JTextField { }).jinit_JTextField_0();
        this.generateJButton = (JButton { }).jinit_JButton_0();
        this.jPanel2 = (JPanel { }).jinit_JPanel_0();
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.totalFramesJComboBox = (JComboBox { }).jinit_JComboBox_0();
        size = 70;
        animationStringArray2 = ((JString *) JR_newArray(sizeof(JString), size - 1));
        { int index; for (index = 1; index < size; index++) {
            animationStringArray2[index - 1] = JR_ofInt(index);
        } }
        this.totalFramesJComboBox.setModel((DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_1(animationStringArray2));
        this.jLabel2 = (JLabel { }).jinit_JLabel_0();
        this.totalAnimationsJComboBox = (JComboBox { }).jinit_JComboBox_0();
        animationStringArray = ((JString *) JR_newArray(sizeof(JString), size - 1));
        { int index; for (index = 1; index < size; index++) {
            animationStringArray[index - 1] = JR_ofInt(index);
        } }
        this.totalAnimationsJComboBox.setModel((DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_1(animationStringArray));
        this.jLabel3 = (JLabel { }).jinit_JLabel_0();
        this.spriteTypeJComboBox = (JComboBox { }).jinit_JComboBox_0();
        jtemp2 = SpriteSplitterUtil_getInstance();
        jtemp3 = SpriteSplitterUtil_getInstance();
        jtemp4 = SpriteSplitterUtil_getInstance();
        this.spriteTypeJComboBox.setModel((DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_1(((JString *) JR_arrayOfRef(3, jtemp2.DIRECTIONAL_ANIMATIONS, jtemp3.HORIZONTAL_ANIMATIONS, jtemp4.HORIZONTAL_SPRITE))));
        this.jLabel7 = (JLabel { }).jinit_JLabel_0();
        this.increaseWidthTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel8 = (JLabel { }).jinit_JLabel_0();
        this.increaseHeightTextField = (JTextField { }).jinit_JTextField_0();
        this.writeOverOriginalJCheckBox.setText(JR_lit("Write Over Original"));
        this.writeOverOriginalJCheckBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        jtemp5 = CommonPhoneStrings_getInstance();
        this.widthReductionTextField.setText(jtemp5.ZERO);
        this.widthReductionTextField.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel5.setText(JR_lit("Less Width:"));
        this.jLabel4.setText(JR_lit("Results:"));
        jPanel1Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        
        
        
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.jLabel4).addGap(0, 0, (Short_jclinit(), Short_MAX_VALUE))));
        
        
        
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.jLabel4).addGap(0, 184, (Short_jclinit(), Short_MAX_VALUE))));
        this.jLabel6.setText(JR_lit("Less Height:"));
        jtemp12 = CommonPhoneStrings_getInstance();
        this.heightReductionTextField.setText(jtemp12.ZERO);
        this.generateJButton.setText(JR_lit("Generate"));
        this.generateJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel1.setText(JR_lit("Row Total:"));
        this.totalFramesJComboBox.setSelectedIndex(1);
        this.totalFramesJComboBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel2.setText(JR_lit("Column Total :"));
        this.totalAnimationsJComboBox.setSelectedIndex(3);
        this.totalAnimationsJComboBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel3.setText(JR_lit("Type:"));
        this.spriteTypeJComboBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        jPanel2Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(GroupLayout_Alignment.TRAILING, jPanel2Layout.createSequentialGroup().addContainerGap().addComponent(this.jLabel1).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.totalFramesJComboBox, GroupLayout_PREFERRED_SIZE, 48, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel2).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.totalAnimationsJComboBox, GroupLayout_PREFERRED_SIZE, 39, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel3).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.spriteTypeJComboBox, GroupLayout_PREFERRED_SIZE, 172, GroupLayout_PREFERRED_SIZE).addContainerGap(GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
        
        
        
        
        
        
        
        
        
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(jPanel2Layout.createSequentialGroup().addContainerGap(GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).addGroup(jPanel2Layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.totalFramesJComboBox, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel2).addComponent(this.totalAnimationsJComboBox, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel3).addComponent(this.spriteTypeJComboBox, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE))));
        this.jLabel7.setText(JR_lit("More Width:"));
        jtemp36 = CommonPhoneStrings_getInstance();
        this.increaseWidthTextField.setText(jtemp36.ZERO);
        this.increaseWidthTextField.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel8.setText(JR_lit("More Height:"));
        jtemp37 = CommonPhoneStrings_getInstance();
        this.increaseHeightTextField.setText(jtemp37.ZERO);
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jPanel2, GroupLayout_PREFERRED_SIZE, 415, (Short_jclinit(), Short_MAX_VALUE)).addGap(78, 78, 78)).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.jPanel1, GroupLayout_DEFAULT_SIZE, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.writeOverOriginalJCheckBox).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.generateJButton)).addGroup(layout.createSequentialGroup().addComponent(this.jLabel5).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.widthReductionTextField, GroupLayout_PREFERRED_SIZE, 41, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel6).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.heightReductionTextField, GroupLayout_PREFERRED_SIZE, 46, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel7).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.increaseWidthTextField, GroupLayout_PREFERRED_SIZE, 41, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel8).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.increaseHeightTextField, GroupLayout_PREFERRED_SIZE, 46, GroupLayout_PREFERRED_SIZE))).addGap(0, 0, (Short_jclinit(), Short_MAX_VALUE)))).addContainerGap()));
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jPanel2, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel7).addComponent(this.increaseWidthTextField, GroupLayout_PREFERRED_SIZE, 22, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel8).addComponent(this.increaseHeightTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel5).addComponent(this.widthReductionTextField, GroupLayout_PREFERRED_SIZE, 22, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel6).addComponent(this.heightReductionTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE))).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.writeOverOriginalJCheckBox).addComponent(this.generateJButton)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout_DEFAULT_SIZE, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
   }
   void writeOverOriginalJCheckBoxActionPerformed(ActionEvent evt)
   {
   }
   void generateJButtonActionPerformed(ActionEvent evt)
   {
        this.process();
   }
   void spriteTypeJComboBoxActionPerformed(ActionEvent evt)
   {
        SpriteSplitterUtil spriteSplitterUtil;
        spriteSplitterUtil = SpriteSplitterUtil_getInstance();
        this.jLabel1.setText(spriteSplitterUtil.ANIMATIONS_LABELS[this.spriteTypeJComboBox.getSelectedIndex()]);
        this.jLabel2.setText(spriteSplitterUtil.ANIMATIONS_LABELS[this.spriteTypeJComboBox.getSelectedIndex() + 1]);
   }
   void totalAnimationsJComboBoxActionPerformed(ActionEvent evt)
   {
   }
   void totalFramesJComboBoxActionPerformed(ActionEvent evt)
   {
   }
   void widthReductionTextFieldActionPerformed(ActionEvent evt)
   {
   }
   void increaseWidthTextFieldActionPerformed(ActionEvent evt)
   {
   }
   virtual ImageProcessorInput getImageProcessorInput()
   {
        return this.imageProcessorInput;
   }
   virtual void setImageProcessorInput(ImageProcessorInput imageProcessorInput)
   {
        this.imageProcessorInput = imageProcessorInput;
   }
   virtual void visit(BufferedImage generatedBufferedImage, JString name, int index)
   {
      StringMaker jtemp90;
      StringMaker jtemp91;
      StringMaker jtemp92;
      StringMaker jtemp93;
      StringMaker jtemp94;
      StringMaker jtemp95;
      StringMaker jtemp96;
      StringMaker jtemp97;
      StringMaker jtemp98;
      StringMaker jtemp99;
      StringUtil jtemp100;
        File file;
        bool isWritten;
        this.logUtil.putF(this.commonStrings.VISIT, this, this.commonStrings.VISIT);
        this.result = generatedBufferedImage;
        
        this.getParent().repaint();
        file = this.imageProcessorInput.getFiles()[index];
        if (!this.writeOverOriginalJCheckBox.isSelected()) {
            JString filePath;
            int extensionIndex;
            filePath = file.getAbsolutePath();
            extensionIndex = filePath.indexOf_1(this.imageStrings.PNG_EXTENSION);
            jtemp94 = (StringMaker { }).jinit_StringMaker_0();
            jtemp93 = jtemp94.append(filePath.substring_2(0, extensionIndex));
            jtemp92 = jtemp93.append(this.commonSeps.UNDERSCORE);
            jtemp91 = jtemp92.append(name);
            jtemp90 = jtemp91.append(this.imageStrings.PNG_EXTENSION);
            filePath = jtemp90.toString();
            file = (File { }).jinit_File_1(filePath);
        }
        isWritten = ImageIO_write(((RenderedImage)(this.result)), this.imageStrings.PNG, file);
        jtemp100 = StringUtil_getInstance();
        jtemp99 = (StringMaker { }).jinit_StringMaker_0();
        jtemp98 = jtemp99.append(JR_lit("File: "));
        jtemp97 = jtemp98.append(jtemp100.toString1(file));
        jtemp96 = jtemp97.append(JR_lit(" Wrote: "));
        jtemp95 = jtemp96.appendboolean(isWritten);
        this.logUtil.putF(jtemp95.toString(), this, this.commonStrings.RUN);
   }
};


void SpriteSplitterImageJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


