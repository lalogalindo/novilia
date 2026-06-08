import type {Template} from '../../types/domain';import {TemplateCard} from './TemplateCard';
export function TemplateGallery({templates}:{templates:Template[]}){return <div className="grid gap-6 md:grid-cols-2 xl:grid-cols-3">{templates.map(t=><TemplateCard key={t.id} template={t}/>)}</div>}
