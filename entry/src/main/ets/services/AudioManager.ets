import { media } from '@kit.MediaKit';
import { audio } from '@kit.AudioKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { AudioFiles } from './AudioFiles';

class AudioManager {
  private soundPool: media.SoundPool | null = null;
  private soundMap: Map<string, number> = new Map();  // 名称 -> soundId
  private currentStreamId: number = -1;
  public audioFiles: AudioFiles = new AudioFiles();
  private onPlayFinishCallback?: () => void;

  setOnPlayFinishCallback(callback: () => void) {
    this.onPlayFinishCallback = callback;
  }

  // 初始化并加载所有音频
  async init(context: Context | undefined): Promise<void> {
    if (this.soundPool !== null) return;

    const audioRendererInfo: audio.AudioRendererInfo = {
      usage: audio.StreamUsage.STREAM_USAGE_MUSIC,
      rendererFlags: 0
    };

    try {
      this.soundPool = await media.createSoundPool(1, audioRendererInfo);

      for (const name of this.audioFiles.shengMu) {
        await this.loadSound(context, name, 'mp3');
      }

      for (const name of this.audioFiles.yunMu) {
        await this.loadSound(context, name, 'mp3');
      }

      for (const name of this.audioFiles.upper) {
        await this.loadSound(context, `letters/${name}`, 'mp3');
      }

      console.info(`Loaded ${this.soundMap.size} audio files`);
    } catch (err) {
      console.error('AudioManager init failed', err);
    }
  }

  // 加载单个音频
  private async loadSound(context: Context | undefined, name: string, suffix: string): Promise<void> {
    if (!this.soundPool || !context) return;

    try {
      const fd = await context.resourceManager.getRawFd(`${name}.${suffix}`);
      const soundId = await this.soundPool.load(fd.fd, fd.offset, fd.length);
      this.soundMap.set(name, soundId);
      console.info(`Loaded: ${name}.${suffix} -> ${soundId}`);
    } catch (err) {
      console.error(`Failed to load ${name}.${suffix}`, err);
    }
  }

  // 播放指定音频（核心方法）
  play(soundName: string): void {
    const soundId = this.soundMap.get(soundName);
    if (soundId === undefined) {
      console.warn(`Sound not found: ${soundName}`);
      return;
    }

    if (!this.soundPool) {
      console.warn('SoundPool not initialized');
      return;
    }

    const playParams: media.PlayParameters = {
      loop: 0,
      rate: audio.AudioRendererRate.RENDER_RATE_NORMAL,
      leftVolume: 1.0,
      rightVolume: 1.0,
      priority: 0
    };

    this.soundPool.play(soundId, playParams)
      .then((streamId: number) => {
        this.currentStreamId = streamId;
        console.info(`Playing: ${soundName}`);
      })
      .catch((err: BusinessError) => {
        console.error(`Play failed: ${soundName}`, err);
      });

    this.soundPool?.on('playFinished', () => {
      console.info('Play finished');
      if (this.onPlayFinishCallback) {
        this.onPlayFinishCallback();
      }
    });
  }

  // 释放资源
  release(): void {
    if (this.currentStreamId !== -1 && this.soundPool) {
      this.soundPool.stop(this.currentStreamId).catch(() => {
        console.error('sound pool stop error');
      });
    }
    if (this.soundPool) {
      this.soundPool.release().catch(() => {
        console.error('sound pool release error');
      });
      this.soundPool = null;
    }
    this.soundMap.clear();
  }
}

export default new AudioManager();