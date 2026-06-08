package com.createpsifix.mixin;

import com.simibubi.create.content.contraptions.AbstractContraptionEntity;
import com.simibubi.create.content.contraptions.actors.psi.PortableStorageInterfaceMovement;
import com.simibubi.create.content.contraptions.behaviour.MovementBehaviour;
import com.simibubi.create.content.contraptions.behaviour.MovementContext;
import com.simibubi.create.content.trains.entity.CarriageContraption;
import net.minecraft.core.BlockPos;
import net.minecraft.world.phys.Vec3;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Shadow;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

@Mixin(value = AbstractContraptionEntity.class, remap = false)
public abstract class AbstractContraptionEntityMixin {

    /**
     * 修复移动式流体接口在列车到站时无法检测的问题
     *
     * 原因：列车精确停靠时，shouldActorTrigger 返回 false，导致 visitNewPosition 未被调用
     * 解决：为 PortableStorageInterfaceMovement 添加特殊处理，当列车低速或停止时强制触发
     */
    @Inject(
        method = "shouldActorTrigger",
        at = @At("RETURN"),
        cancellable = true,
        remap = false
    )
    private void onShouldActorTrigger(
        MovementContext context,
        Object blockInfo,
        MovementBehaviour actor,
        Vec3 actorPosition,
        BlockPos gridPosition,
        CallbackInfoReturnable<Boolean> cir
    ) {
        // 只处理列车上的便携式存储接口
        if (!(actor instanceof PortableStorageInterfaceMovement)) {
            return;
        }

        if (!(context.contraption instanceof CarriageContraption)) {
            return;
        }

        // 如果原方法已经返回 true，不需要修改
        if (cir.getReturnValue()) {
            return;
        }

        // 关键修复：当列车速度很低（接近停靠）时，强制允许触发
        // 这样即使 BlockPos 没有变化，也能检测到静态接口
        double motionLength = context.motion.length();
        if (motionLength < 0.1) {
            // 低速或停止状态，强制触发检测
            cir.setReturnValue(true);
        }
    }
}
